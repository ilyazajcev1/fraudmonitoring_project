with tb1 as (
select card_id, ARRAY_AGG(tx_id ORDER BY tx_time) AS tx_ids,
client_id, 
count(*) as count_transaction,
min(amount) as min_amount, 
max(amount) as max_amount,
min(tx_time) as min_time,
max(tx_time) as max_time
from transactions as t1
where amount < 1000
group by t1.card_id, t1.client_id
having count(*) >= 3
and max(tx_time) - min(tx_time) <= interval '20 minutes')
select tx_ids, card_id, client_id, count_transaction, min_amount, max_amount, min_time, max_time
from tb1 
where exists (
select 1 
from transactions as t2 
where t2.card_id = tb1.card_id
and t2.tx_time <= tb1.max_time + interval '15 minutes'
and t2.amount > 10000)
