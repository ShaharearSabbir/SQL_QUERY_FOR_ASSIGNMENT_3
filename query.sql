1
select
  b.booking_id,
  u.name as customer_name,
  v.name as vehicle_name,
  b.start_date,
  b.end_date,
  b.status
from
  bookings as b
  inner join users as u on b.user_id = u.user_id
  inner join vehicles as v on b.vehicle_id = v.vehicle_id;
  
  
  
  2
  select
  *
from
  vehicles
where
  vehicle_id not in (
    select
      vehicle_id
    from
      bookings
  )
  
  
  
  3
  select
  *
from
  vehicles
where
  status = 'available'
  and type = 'car'
  
  
  4
  select
  v.name as "vehicle_name",
  count(*) as total_bookings
from
  bookings as b
  inner join vehicles as v on b.vehicle_id = v.vehicle_id
group by
  v.name
having
  count(*) > 2
