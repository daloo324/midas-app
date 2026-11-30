-- Client industry is one of Midas Media's 18 target sectors (or empty).
-- Already applied to the live project on 2026-11-30; this file keeps the repo in step.

update public.clients set industry = case industry
  when 'Food and drink' then 'Food & Beverage'
  when 'Health and fitness' then 'Health, Beauty & Fitness'
  when 'Tech' then 'Telecoms & Technology'
  when 'Transport' then 'Transport & Logistics'
  else industry end;
update public.clients set industry = 'Automotive' where name = 'Example Auto Parts';

alter table public.clients add constraint clients_industry_sector_check check (industry is null or industry in (
  'Creative, Media & Marketing','Telecoms & Technology','Government & Parastatals','Mining & Energy',
  'Education','Health, Beauty & Fitness','Financial Services','Professional & Business Services',
  'Retail','FMCG','Food & Beverage','Hospitality & Accommodation','Events','Property & Real Estate',
  'Construction & Engineering','Automotive','Transport & Logistics','NGOs & Development'));
