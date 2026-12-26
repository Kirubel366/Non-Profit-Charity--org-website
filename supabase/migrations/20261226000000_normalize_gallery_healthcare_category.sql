-- Normalize legacy gallery category values to the canonical stored value.
-- Display label remains "Healthcare" in application code.
update public.gallery_items
set category = 'HealthCare'
where category is not null
  and lower(regexp_replace(trim(category), '[[:space:]_-]+', '', 'g')) = 'healthcare';
