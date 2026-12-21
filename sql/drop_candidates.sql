select 'shared_device' as signal_type,
device_id as indicator_value,
count(distinct client_id) as count_client, 
count(*) as count_transaction, 
sum(amount) as sum_amount
from transactions
where device_id is not null
group by device_id
   having(count(distinct client_id)) > 1
union all
   select 'shared_ip' as signal_type,
ip_address, 
count(distinct client_id) as count_client, 
count(*) as count_transaction, 
sum(amount) as sum_amount
from transactions
where ip_address is not null
group by ip_address
having(count(distinct client_id)) > 1
