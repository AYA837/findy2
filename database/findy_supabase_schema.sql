-- Findy database schema for Supabase
-- PostgreSQL / Supabase
--
-- Setup:
-- 1. Run this script in Supabase SQL Editor on a NEW project.
-- 2. Enable the Supabase Storage bucket "findy-images" (private or public,
--    depending on the app's image-display strategy).
-- 3. Configure the Flutter app to use Supabase Auth and these table names.
-- 4. The supplied Findy ZIP currently uses mock/in-memory data; this schema
--    does not connect the Flutter UI by itself. Implement repository/service
--    calls and add supabase_flutter to pubspec.yaml.
--
-- Authentication:
-- Supabase Auth owns credentials. This schema deliberately does NOT store
-- passwords, password hashes, or password-reset tokens.
--
-- Roles:
-- profiles.role = 'user' | 'admin' (platform-wide role)
-- community_members.role = 'member' | 'communityAdmin' (community-scoped role)
--
-- Report fields preserve the Findy model vocabulary:
-- name, category_id, type, date, location, reporter_id, reporter_phone,
-- description, status, pinned, photo_url, return_reported_by, return_note,
-- handed_over_to, community_id, created_at.

begin;

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------------------
-- 1. Profiles (one profile for each Supabase Auth user)
-- ---------------------------------------------------------------------------

create table if not exists public.profiles (
    id uuid primary key references auth.users(id) on delete cascade,
    full_name text not null check (length(trim(full_name)) > 0),
    phone text,
    email text,
    role text not null default 'user'
        check (role in ('user', 'admin')),
    profile_image text,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now()
);

create unique index if not exists profiles_email_lower_unique
    on public.profiles (lower(email))
    where email is not null;

-- Create a profile automatically after Supabase Auth creates a user.
-- The user may complete/change full_name and phone later.
create or replace function public.handle_new_auth_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
    insert into public.profiles (id, full_name, email)
    values (
        new.id,
        coalesce(
            nullif(trim(new.raw_user_meta_data ->> 'full_name'), ''),
            nullif(split_part(coalesce(new.email, ''), '@', 1), ''),
            'Findy user'
        ),
        new.email
    )
    on conflict (id) do nothing;

    return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute procedure public.handle_new_auth_user();

-- ---------------------------------------------------------------------------
-- 2. Organizations (enterprise registration in Findy's current UI)
-- ---------------------------------------------------------------------------

create table if not exists public.organizations (
    id uuid primary key default gen_random_uuid(),
    owner_user_id uuid references public.profiles(id) on delete set null,
    name text not null check (length(trim(name)) > 0),
    contact_name text not null check (length(trim(contact_name)) > 0),
    contact_email text not null,
    contact_phone text,
    status text not null default 'pending'
        check (status in ('pending', 'approved', 'rejected', 'suspended')),
    reviewed_by uuid references public.profiles(id) on delete set null,
    reviewed_at timestamptz,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now()
);

create index if not exists organizations_owner_idx
    on public.organizations (owner_user_id);
create index if not exists organizations_status_created_idx
    on public.organizations (status, created_at desc);

-- ---------------------------------------------------------------------------
-- 3. Communities
-- ---------------------------------------------------------------------------

create table if not exists public.communities (
    id uuid primary key default gen_random_uuid(),
    name text not null check (length(trim(name)) > 0),
    description text not null default '',
    image_url text,
    organization_id uuid references public.organizations(id) on delete set null,
    admin_id uuid references public.profiles(id) on delete set null,
    location text,
    address text,
    phone text,
    guidelines text,
    category text,
    require_approval boolean not null default true,
    status text not null default 'pending'
        check (status in ('pending', 'approved', 'rejected', 'suspended', 'archived')),
    reviewed_by uuid references public.profiles(id) on delete set null,
    reviewed_at timestamptz,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now(),
    deleted_at timestamptz
);

create index if not exists communities_status_created_idx
    on public.communities (status, created_at desc);
create index if not exists communities_admin_idx
    on public.communities (admin_id);
create index if not exists communities_name_idx
    on public.communities (lower(name));

-- ---------------------------------------------------------------------------
-- 3. Community memberships and join requests
-- ---------------------------------------------------------------------------

create table if not exists public.community_members (
    id uuid primary key default gen_random_uuid(),
    community_id uuid not null
        references public.communities(id) on delete cascade,
    user_id uuid not null
        references public.profiles(id) on delete cascade,
    role text not null default 'member'
        check (role in ('member', 'communityAdmin')),
    status text not null default 'active'
        check (status in ('active', 'removed')),
    joined_at timestamptz not null default now(),
    removed_at timestamptz,
    unique (community_id, user_id)
);

create index if not exists community_members_user_status_idx
    on public.community_members (user_id, status);
create index if not exists community_members_community_status_idx
    on public.community_members (community_id, status);

create table if not exists public.community_requests (
    id uuid primary key default gen_random_uuid(),
    community_id uuid not null
        references public.communities(id) on delete cascade,
    user_id uuid references public.profiles(id) on delete set null,
    requester_name text not null check (length(trim(requester_name)) > 0),
    requester_phone text not null check (length(trim(requester_phone)) > 0),
    status text not null default 'pending'
        check (status in ('pending', 'accepted', 'rejected', 'cancelled')),
    requested_at timestamptz not null default now(),
    reviewed_by uuid references public.profiles(id) on delete set null,
    reviewed_at timestamptz
);

create unique index if not exists one_pending_community_request_per_user
    on public.community_requests (community_id, user_id)
    where user_id is not null and status = 'pending';

create unique index if not exists one_pending_community_request_per_phone
    on public.community_requests (community_id, requester_phone)
    where status = 'pending';

create index if not exists community_requests_status_date_idx
    on public.community_requests (community_id, status, requested_at desc);

-- ---------------------------------------------------------------------------
-- 4. Item categories
-- ---------------------------------------------------------------------------

create table if not exists public.item_categories (
    id uuid primary key default gen_random_uuid(),
    community_id uuid references public.communities(id) on delete cascade,
    name text not null check (length(trim(name)) > 0),
    is_active boolean not null default true,
    sort_order integer not null default 0,
    created_by uuid references public.profiles(id) on delete set null,
    created_at timestamptz not null default now()
);

create unique index if not exists item_categories_unique_name
    on public.item_categories (coalesce(community_id, '00000000-0000-0000-0000-000000000000'::uuid), lower(name));

create index if not exists item_categories_active_order_idx
    on public.item_categories (community_id, is_active, sort_order, name);

-- ---------------------------------------------------------------------------
-- 5. Lost and found reports
-- ---------------------------------------------------------------------------

create table if not exists public.item_reports (
    id uuid primary key default gen_random_uuid(),
    name text not null check (length(trim(name)) > 0),
    category_id uuid references public.item_categories(id) on delete set null,
    category_name text not null,
    type text not null check (type in ('lost', 'found')),
    date date not null,
    location text not null check (length(trim(location)) > 0),
    reporter_id uuid references public.profiles(id) on delete set null,
    reporter_name text not null check (length(trim(reporter_name)) > 0),
    reporter_phone text not null check (length(trim(reporter_phone)) > 0),
    description text not null default '',
    -- Matches ReportStatus: open -> pending_review -> resolved.
    status text not null default 'open'
        check (status in ('open', 'pending_review', 'resolved')),
    pinned boolean not null default false,
    -- Main/thumbnail photo URL. Additional photos live in item_photos.
    photo_url text,
    -- Return report submitted by a member for admin review.
    return_reported_by text,
    return_note text,
    -- Resolved LOST item details.
    resolved_by text,
    resolved_by_phone text,
    resolved_on timestamptz,
    -- Handed-over FOUND item details. Handover does not change report status.
    handed_over_to text,
    handed_over_to_phone text,
    handed_over_on timestamptz,
    community_id uuid references public.communities(id) on delete set null,
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now(),
    deleted_at timestamptz,
    check (status = 'open' or type = 'lost')
);

create index if not exists item_reports_community_type_status_date_idx
    on public.item_reports (community_id, type, status, date desc);
create index if not exists item_reports_category_date_idx
    on public.item_reports (category_id, date desc);
create index if not exists item_reports_reporter_date_idx
    on public.item_reports (reporter_id, created_at desc);
create index if not exists item_reports_pinned_date_idx
    on public.item_reports (community_id, pinned desc, date desc);
create index if not exists item_reports_name_idx
    on public.item_reports (lower(name));

-- Keep category_name as a snapshot for display if the category is later deleted.
create or replace function public.check_report_category_scope()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
    if new.category_id is not null and not exists (
        select 1
        from public.item_categories c
        where c.id = new.category_id
          and (c.community_id is null or c.community_id = new.community_id)
    ) then
        raise exception 'Category must be global or belong to this community';
    end if;

    return new;
end;
$$;

drop trigger if exists item_report_category_scope on public.item_reports;
create trigger item_report_category_scope
before insert or update of category_id, community_id on public.item_reports
for each row execute procedure public.check_report_category_scope();

create or replace function public.sync_report_category_name()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
    update public.item_reports
       set category_name = new.name
     where category_id = new.id;
    return new;
end;
$$;

drop trigger if exists item_category_name_sync on public.item_categories;
create trigger item_category_name_sync
after update of name on public.item_categories
for each row
when (old.name is distinct from new.name)
execute procedure public.sync_report_category_name();

-- ---------------------------------------------------------------------------
-- 6. Report photos
-- ---------------------------------------------------------------------------

create table if not exists public.item_photos (
    id uuid primary key default gen_random_uuid(),
    report_id uuid not null
        references public.item_reports(id) on delete cascade,
    photo_url text not null check (length(trim(photo_url)) > 0),
    storage_path text,
    mime_type text,
    byte_size bigint check (byte_size is null or byte_size >= 0),
    sort_order integer not null default 0,
    uploaded_by uuid references public.profiles(id) on delete set null,
    created_at timestamptz not null default now()
);

create index if not exists item_photos_report_order_idx
    on public.item_photos (report_id, sort_order);

-- ---------------------------------------------------------------------------
-- 7. Claims, recovery requests, recoveries and handovers
-- ---------------------------------------------------------------------------

create table if not exists public.item_claims (
    report_id uuid primary key
        references public.item_reports(id) on delete cascade,
    status text not null default 'unclaimed'
        check (status in ('unclaimed', 'claimed')),
    claimed_by_user uuid references public.profiles(id) on delete set null,
    claimant_name text,
    claimant_contact text,
    claimed_at timestamptz,
    updated_at timestamptz not null default now(),
    check (
        (status = 'unclaimed' and claimed_by_user is null
            and claimant_name is null and claimant_contact is null and claimed_at is null)
        or
        (status = 'claimed' and length(trim(coalesce(claimant_name, ''))) > 0
            and claimed_at is not null)
    )
);

create table if not exists public.item_recovery_requests (
    id uuid primary key default gen_random_uuid(),
    report_id uuid not null
        references public.item_reports(id) on delete cascade,
    submitted_by uuid references public.profiles(id) on delete set null,
    submitted_by_name text not null check (length(trim(submitted_by_name)) > 0),
    note text not null check (length(trim(note)) > 0),
    status text not null default 'pending'
        check (status in ('pending', 'accepted', 'rejected')),
    submitted_at timestamptz not null default now(),
    reviewed_by uuid references public.profiles(id) on delete set null,
    reviewed_at timestamptz
);

create unique index if not exists one_pending_recovery_request_per_report
    on public.item_recovery_requests (report_id)
    where status = 'pending';

create index if not exists recovery_requests_status_date_idx
    on public.item_recovery_requests (status, submitted_at desc);

create table if not exists public.item_recoveries (
    report_id uuid primary key
        references public.item_reports(id) on delete cascade,
    recovered_by uuid references public.profiles(id) on delete set null,
    recovered_by_name text not null check (length(trim(recovered_by_name)) > 0),
    recovered_contact text,
    recovered_at timestamptz not null,
    recorded_by uuid references public.profiles(id) on delete set null,
    created_at timestamptz not null default now()
);

create table if not exists public.item_handovers (
    report_id uuid primary key
        references public.item_reports(id) on delete cascade,
    recipient_user_id uuid references public.profiles(id) on delete set null,
    recipient_name text not null check (length(trim(recipient_name)) > 0),
    recipient_contact text,
    handed_over_at timestamptz not null,
    recorded_by uuid references public.profiles(id) on delete set null,
    created_at timestamptz not null default now()
);

-- Enforce that claims/handovers belong to found reports and recovery records
-- belong to lost reports.
create or replace function public.check_report_operation_type()
returns trigger
language plpgsql
set search_path = ''
as $$
declare
    report_type text;
begin
    select r.type into report_type
      from public.item_reports r
     where r.id = new.report_id;

    if tg_table_name = 'item_claims' or tg_table_name = 'item_handovers' then
        if report_type is distinct from 'found' then
            raise exception 'Claims and handovers are only valid for found reports';
        end if;
    elsif tg_table_name in ('item_recovery_requests', 'item_recoveries') then
        if report_type is distinct from 'lost' then
            raise exception 'Recovery operations are only valid for lost reports';
        end if;
    end if;

    return new;
end;
$$;

drop trigger if exists item_claims_report_type_check on public.item_claims;
create trigger item_claims_report_type_check
before insert or update of report_id on public.item_claims
for each row execute procedure public.check_report_operation_type();

drop trigger if exists item_handovers_report_type_check on public.item_handovers;
create trigger item_handovers_report_type_check
before insert or update of report_id on public.item_handovers
for each row execute procedure public.check_report_operation_type();

drop trigger if exists recovery_requests_report_type_check on public.item_recovery_requests;
create trigger recovery_requests_report_type_check
before insert or update of report_id on public.item_recovery_requests
for each row execute procedure public.check_report_operation_type();

drop trigger if exists item_recoveries_report_type_check on public.item_recoveries;
create trigger item_recoveries_report_type_check
before insert or update of report_id on public.item_recoveries
for each row execute procedure public.check_report_operation_type();

-- ---------------------------------------------------------------------------
-- 8. Announcements, activity log and preferences
-- ---------------------------------------------------------------------------

create table if not exists public.community_announcements (
    id uuid primary key default gen_random_uuid(),
    community_id uuid not null
        references public.communities(id) on delete cascade,
    created_by uuid references public.profiles(id) on delete set null,
    message text not null check (length(trim(message)) > 0),
    created_at timestamptz not null default now(),
    updated_at timestamptz not null default now(),
    archived_at timestamptz
);

create index if not exists announcements_community_date_idx
    on public.community_announcements (community_id, created_at desc);

create table if not exists public.activity_log (
    id uuid primary key default gen_random_uuid(),
    community_id uuid references public.communities(id) on delete set null,
    actor_user_id uuid references public.profiles(id) on delete set null,
    action_type text not null,
    summary text not null,
    entity_type text,
    entity_id uuid,
    created_at timestamptz not null default now()
);

create index if not exists activity_log_community_date_idx
    on public.activity_log (community_id, created_at desc);
create index if not exists activity_log_actor_date_idx
    on public.activity_log (actor_user_id, created_at desc);
create index if not exists activity_log_entity_idx
    on public.activity_log (entity_type, entity_id);

create table if not exists public.user_preferences (
    user_id uuid primary key
        references public.profiles(id) on delete cascade,
    theme_mode text not null default 'system'
        check (theme_mode in ('light', 'dark', 'system')),
    locale text not null default 'en',
    updated_at timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- 9. Updated-at helper
-- ---------------------------------------------------------------------------

create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
    new.updated_at = now();
    return new;
end;
$$;

drop trigger if exists profiles_set_updated_at on public.profiles;
create trigger profiles_set_updated_at before update on public.profiles
for each row execute procedure public.set_updated_at();

drop trigger if exists organizations_set_updated_at on public.organizations;
create trigger organizations_set_updated_at before update on public.organizations
for each row execute procedure public.set_updated_at();

drop trigger if exists communities_set_updated_at on public.communities;
create trigger communities_set_updated_at before update on public.communities
for each row execute procedure public.set_updated_at();

drop trigger if exists reports_set_updated_at on public.item_reports;
create trigger reports_set_updated_at before update on public.item_reports
for each row execute procedure public.set_updated_at();

-- ---------------------------------------------------------------------------
-- 10. Security helper functions
-- SECURITY DEFINER avoids recursive RLS checks when checking memberships.
-- ---------------------------------------------------------------------------

create or replace function public.is_platform_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
    select exists (
        select 1 from public.profiles p
        where p.id = (select auth.uid()) and p.role = 'admin'
    );
$$;

create or replace function public.is_community_admin(target_community_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
    select exists (
        select 1
        from public.community_members cm
        where cm.community_id = target_community_id
          and cm.user_id = (select auth.uid())
          and cm.role = 'communityAdmin'
          and cm.status = 'active'
    );
$$;

create or replace function public.is_active_community_member(target_community_id uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
    select exists (
        select 1
        from public.community_members cm
        where cm.community_id = target_community_id
          and cm.user_id = (select auth.uid())
          and cm.status = 'active'
    );
$$;

-- ---------------------------------------------------------------------------
-- 11. Row Level Security
-- ---------------------------------------------------------------------------

alter table public.profiles enable row level security;
alter table public.organizations enable row level security;
alter table public.communities enable row level security;
alter table public.community_members enable row level security;
alter table public.community_requests enable row level security;
alter table public.item_categories enable row level security;
alter table public.item_reports enable row level security;
alter table public.item_photos enable row level security;
alter table public.item_claims enable row level security;
alter table public.item_recovery_requests enable row level security;
alter table public.item_recoveries enable row level security;
alter table public.item_handovers enable row level security;
alter table public.community_announcements enable row level security;
alter table public.activity_log enable row level security;
alter table public.user_preferences enable row level security;

-- Profiles: users see/update their own profile; platform admins can manage all.
drop policy if exists "profiles_select_own_or_admin" on public.profiles;
create policy "profiles_select_own_or_admin" on public.profiles
for select to authenticated
using (id = (select auth.uid()) or public.is_platform_admin());

drop policy if exists "profiles_update_own_or_admin" on public.profiles;
create policy "profiles_update_own_or_admin" on public.profiles
for update to authenticated
using (id = (select auth.uid()) or public.is_platform_admin())
with check (
    (id = (select auth.uid()) and role = 'user')
    or public.is_platform_admin()
);

-- Organizations: owner can read their own registration; platform admins review.
drop policy if exists "organizations_read_owner_or_admin" on public.organizations;
create policy "organizations_read_owner_or_admin" on public.organizations
for select to authenticated
using (owner_user_id = (select auth.uid()) or public.is_platform_admin());

drop policy if exists "organizations_create_own" on public.organizations;
create policy "organizations_create_own" on public.organizations
for insert to authenticated
with check (
    owner_user_id = (select auth.uid())
    and status = 'pending'
);

drop policy if exists "organizations_update_admin" on public.organizations;
create policy "organizations_update_admin" on public.organizations
for update to authenticated
using (public.is_platform_admin())
with check (public.is_platform_admin());

-- Communities: approved communities are discoverable; creators see pending
-- requests; platform admins manage approval; community admins manage their own.
drop policy if exists "communities_read_visible" on public.communities;
create policy "communities_read_visible" on public.communities
for select to anon, authenticated
using (
    status = 'approved' and deleted_at is null
    or admin_id = (select auth.uid())
    or public.is_platform_admin()
    or public.is_community_admin(id)
);

drop policy if exists "communities_create_pending" on public.communities;
create policy "communities_create_pending" on public.communities
for insert to authenticated
with check (
    admin_id = (select auth.uid())
    and status = 'pending'
);

drop policy if exists "communities_update_admin" on public.communities;
create policy "communities_update_admin" on public.communities
for update to authenticated
using (
    public.is_platform_admin()
    or public.is_community_admin(id)
)
with check (
    public.is_platform_admin()
    or (public.is_community_admin(id) and status = 'approved')
);

-- Memberships: users see their own memberships; community admins/admins manage.
drop policy if exists "community_members_read" on public.community_members;
create policy "community_members_read" on public.community_members
for select to authenticated
using (
    user_id = (select auth.uid())
    or public.is_platform_admin()
    or public.is_community_admin(community_id)
);

drop policy if exists "community_members_manage" on public.community_members;
create policy "community_members_manage" on public.community_members
for all to authenticated
using (public.is_platform_admin() or public.is_community_admin(community_id))
with check (public.is_platform_admin() or public.is_community_admin(community_id));

-- Join requests: requester can create/read/cancel own; community admins review.
drop policy if exists "community_requests_read" on public.community_requests;
create policy "community_requests_read" on public.community_requests
for select to authenticated
using (
    user_id = (select auth.uid())
    or public.is_platform_admin()
    or public.is_community_admin(community_id)
);

drop policy if exists "community_requests_create_own" on public.community_requests;
create policy "community_requests_create_own" on public.community_requests
for insert to authenticated
with check (
    user_id = (select auth.uid())
    and status = 'pending'
    and exists (
        select 1 from public.communities c
        where c.id = community_id and c.status = 'approved'
    )
);

drop policy if exists "community_requests_update" on public.community_requests;
create policy "community_requests_update" on public.community_requests
for update to authenticated
using (
    user_id = (select auth.uid())
    or public.is_platform_admin()
    or public.is_community_admin(community_id)
)
with check (
    public.is_platform_admin()
    or public.is_community_admin(community_id)
    or (user_id = (select auth.uid()) and status = 'cancelled')
);

-- Categories: readable; platform/community admins manage.
drop policy if exists "categories_read" on public.item_categories;
create policy "categories_read" on public.item_categories
for select to anon, authenticated
using (
    is_active
    or public.is_platform_admin()
    or (community_id is not null and public.is_community_admin(community_id))
);

drop policy if exists "categories_manage" on public.item_categories;
create policy "categories_manage" on public.item_categories
for all to authenticated
using (
    public.is_platform_admin()
    or (community_id is not null and public.is_community_admin(community_id))
)
with check (
    public.is_platform_admin()
    or (community_id is not null and public.is_community_admin(community_id))
);

-- Reports: visible reports can be browsed; owners/admins manage.
drop policy if exists "reports_read_visible" on public.item_reports;
create policy "reports_read_visible" on public.item_reports
for select to anon, authenticated
using (
    deleted_at is null
    and status <> 'pending_review'
    and (
        community_id is null
        or exists (
            select 1 from public.communities c
            where c.id = community_id and c.status = 'approved'
        )
    )
    or reporter_id = (select auth.uid())
    or public.is_platform_admin()
    or (community_id is not null and public.is_community_admin(community_id))
);

drop policy if exists "reports_create_own" on public.item_reports;
create policy "reports_create_own" on public.item_reports
for insert to authenticated
with check (
    reporter_id = (select auth.uid())
    and (
        community_id is null
        or exists (
            select 1 from public.communities c
            where c.id = community_id and c.status = 'approved'
        )
    )
);

drop policy if exists "reports_update_owner_or_admin" on public.item_reports;
create policy "reports_update_owner_or_admin" on public.item_reports
for update to authenticated
using (
    reporter_id = (select auth.uid())
    or public.is_platform_admin()
    or (community_id is not null and public.is_community_admin(community_id))
)
with check (
    reporter_id = (select auth.uid())
    or public.is_platform_admin()
    or (community_id is not null and public.is_community_admin(community_id))
);

drop policy if exists "reports_delete_owner_or_admin" on public.item_reports;
create policy "reports_delete_owner_or_admin" on public.item_reports
for delete to authenticated
using (
    reporter_id = (select auth.uid())
    or public.is_platform_admin()
    or (community_id is not null and public.is_community_admin(community_id))
);

-- Photos follow access to their parent report.
drop policy if exists "photos_read_with_report" on public.item_photos;
create policy "photos_read_with_report" on public.item_photos
for select to anon, authenticated
using (
    exists (
        select 1 from public.item_reports r
        where r.id = report_id
          and (
              (r.deleted_at is null and r.status <> 'pending_review')
              or r.reporter_id = (select auth.uid())
              or public.is_platform_admin()
              or (r.community_id is not null and public.is_community_admin(r.community_id))
          )
    )
);

drop policy if exists "photos_insert_for_own_report" on public.item_photos;
create policy "photos_insert_for_own_report" on public.item_photos
for insert to authenticated
with check (
    uploaded_by = (select auth.uid())
    and exists (
        select 1 from public.item_reports r
        where r.id = report_id
          and (
              r.reporter_id = (select auth.uid())
              or public.is_platform_admin()
              or (r.community_id is not null and public.is_community_admin(r.community_id))
          )
    )
);

drop policy if exists "photos_delete_owner_or_admin" on public.item_photos;
create policy "photos_delete_owner_or_admin" on public.item_photos
for delete to authenticated
using (
    exists (
        select 1 from public.item_reports r
        where r.id = report_id
          and (
              r.reporter_id = (select auth.uid())
              or public.is_platform_admin()
              or (r.community_id is not null and public.is_community_admin(r.community_id))
          )
    )
);

-- Claims, recovery, recovery requests and handovers:
-- Only the report owner, relevant community admin or platform admin can manage.
drop policy if exists "claims_read" on public.item_claims;
create policy "claims_read" on public.item_claims
for select to authenticated
using (
    exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or claimed_by_user = (select auth.uid())
            or public.is_platform_admin()
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
);

-- A signed-in user may claim somebody else's found-item report.
drop policy if exists "claims_create_own" on public.item_claims;
create policy "claims_create_own" on public.item_claims
for insert to authenticated
with check (
    status = 'claimed'
    and claimed_by_user = (select auth.uid())
    and exists (
        select 1 from public.item_reports r
        where r.id = report_id
          and r.type = 'found'
          and r.reporter_id is distinct from (select auth.uid())
          and r.status not in ('closed', 'pending_review')
    )
);

-- The report owner, community admin or platform admin manages claim records.
drop policy if exists "claims_manage_by_report_owner" on public.item_claims;
create policy "claims_manage_by_report_owner" on public.item_claims
for update to authenticated
using (
    exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or public.is_platform_admin()
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
)
with check (
    exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or public.is_platform_admin()
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
);

drop policy if exists "claims_delete_by_report_owner" on public.item_claims;
create policy "claims_delete_by_report_owner" on public.item_claims
for delete to authenticated
using (
    exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or public.is_platform_admin()
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
);

drop policy if exists "recovery_requests_read" on public.item_recovery_requests;
create policy "recovery_requests_read" on public.item_recovery_requests
for select to authenticated
using (
    submitted_by = (select auth.uid())
    or exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or public.is_platform_admin()
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
);

drop policy if exists "recovery_requests_create_own" on public.item_recovery_requests;
create policy "recovery_requests_create_own" on public.item_recovery_requests
for insert to authenticated
with check (submitted_by = (select auth.uid()) and status = 'pending');

drop policy if exists "recovery_requests_review" on public.item_recovery_requests;
create policy "recovery_requests_review" on public.item_recovery_requests
for update to authenticated
using (
    exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or public.is_platform_admin()
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
)
with check (
    public.is_platform_admin()
    or exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
);

drop policy if exists "recoveries_read" on public.item_recoveries;
create policy "recoveries_read" on public.item_recoveries
for select to authenticated
using (
    exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or public.is_platform_admin()
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
);

drop policy if exists "recoveries_manage" on public.item_recoveries;
create policy "recoveries_manage" on public.item_recoveries
for all to authenticated
using (
    public.is_platform_admin()
    or exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
)
with check (
    public.is_platform_admin()
    or exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
);

drop policy if exists "handovers_read" on public.item_handovers;
create policy "handovers_read" on public.item_handovers
for select to authenticated
using (
    exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or public.is_platform_admin()
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
);

drop policy if exists "handovers_manage" on public.item_handovers;
create policy "handovers_manage" on public.item_handovers
for all to authenticated
using (
    public.is_platform_admin()
    or exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
)
with check (
    public.is_platform_admin()
    or exists (select 1 from public.item_reports r
        where r.id = report_id and (
            r.reporter_id = (select auth.uid())
            or (r.community_id is not null and public.is_community_admin(r.community_id))
        ))
);

-- Announcements: members can read; community admins/platform admins manage.
drop policy if exists "announcements_read" on public.community_announcements;
create policy "announcements_read" on public.community_announcements
for select to authenticated
using (
    public.is_platform_admin()
    or public.is_community_admin(community_id)
    or public.is_active_community_member(community_id)
);

drop policy if exists "announcements_manage" on public.community_announcements;
create policy "announcements_manage" on public.community_announcements
for all to authenticated
using (public.is_platform_admin() or public.is_community_admin(community_id))
with check (public.is_platform_admin() or public.is_community_admin(community_id));

-- Activity log: platform admins and relevant community admins can read.
drop policy if exists "activity_log_read" on public.activity_log;
create policy "activity_log_read" on public.activity_log
for select to authenticated
using (
    public.is_platform_admin()
    or (community_id is not null and public.is_community_admin(community_id))
);

drop policy if exists "activity_log_insert" on public.activity_log;
create policy "activity_log_insert" on public.activity_log
for insert to authenticated
with check (
    actor_user_id = (select auth.uid())
    and (
        community_id is null
        or public.is_platform_admin()
        or public.is_community_admin(community_id)
    )
);

-- Preferences: users can only access their own preferences.
drop policy if exists "preferences_own_all" on public.user_preferences;
create policy "preferences_own_all" on public.user_preferences
for all to authenticated
using (user_id = (select auth.uid()))
with check (user_id = (select auth.uid()));

commit;


-- ---------------------------------------------------------------------------
-- 12. Supabase Storage for item and community photos
-- ---------------------------------------------------------------------------
-- This creates a PUBLIC bucket so report/community photos can be displayed
-- using public URLs. If photos must be private, change public=true to false
-- and use signed URLs plus suitable SELECT policies instead.
insert into storage.buckets (id, name, public)
values ('findy-images', 'findy-images', true)
on conflict (id) do update set public = excluded.public;

drop policy if exists "findy_images_public_read" on storage.objects;
create policy "findy_images_public_read" on storage.objects
for select to anon, authenticated
using (bucket_id = 'findy-images');

drop policy if exists "findy_images_upload_own_folder" on storage.objects;
create policy "findy_images_upload_own_folder" on storage.objects
for insert to authenticated
with check (
    bucket_id = 'findy-images'
    and (storage.foldername(name))[1] = (select auth.uid())::text
);

drop policy if exists "findy_images_update_own_folder" on storage.objects;
create policy "findy_images_update_own_folder" on storage.objects
for update to authenticated
using (
    bucket_id = 'findy-images'
    and (storage.foldername(name))[1] = (select auth.uid())::text
)
with check (
    bucket_id = 'findy-images'
    and (storage.foldername(name))[1] = (select auth.uid())::text
);

drop policy if exists "findy_images_delete_own_folder" on storage.objects;
create policy "findy_images_delete_own_folder" on storage.objects
for delete to authenticated
using (
    bucket_id = 'findy-images'
    and (storage.foldername(name))[1] = (select auth.uid())::text
);

-- ---------------------------------------------------------------------------
-- IMPORTANT MANUAL STEPS AFTER RUNNING THIS SCRIPT
-- ---------------------------------------------------------------------------
-- A. The script creates the public Storage bucket: findy-images.
--    Upload files under a user-owned folder, e.g. <auth.uid()>/reports/<file>.
--    Public bucket means anyone with a photo URL can view that image.
--
-- B. Do not put the Supabase service_role key in the Flutter application.
--    Use the project URL and anon/publishable key in the client.
--
-- C. Promote the first platform administrator manually from the SQL Editor:
--    update public.profiles set role = 'admin' where id = '<AUTH_USER_UUID>';
--
-- D. Enterprise registration should create an auth user, a pending row in
--    public.organizations, then a pending community linked by organization_id.
--    After review, mark the organization/community approved and create the
--    creator's community_members row as communityAdmin.
--
-- E. When a community is approved, create/activate its creator membership:
--    insert into public.community_members (community_id, user_id, role, status)
--    values ('<COMMUNITY_UUID>', '<CREATOR_USER_UUID>', 'communityAdmin', 'active')
--    on conflict (community_id, user_id)
--    do update set role = 'communityAdmin', status = 'active', removed_at = null;
--
-- F. This is a clean-install schema. If your Supabase project already has
--    tables or production data, back it up and migrate carefully rather than
--    running this as a blind replacement.
