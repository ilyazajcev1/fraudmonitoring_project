select t1.card_id, 
t1.tx_id as tx1, 
t2.tx_id as tx2,
t1.tx_country as country1, 
t2.tx_country as country2,
t1.tx_time as time1, 
t2.tx_time as time2,
ROUND(EXTRACT(EPOCH FROM (t2.tx_time - t1.tx_time)) / 60, 1) AS diff_minutes,
t1.amount as amount1, 
t2.amount as amount2,
t1.entry_mode as entry_mode1, 
t2.entry_mode as entry_mode2,
t1.status as status1,
t2.status as status2
from transactions as t1
join transactions as t2 on t1.card_id=t2.card_id
where t1.tx_id < t2.tx_id
and t1.tx_time < t2.tx_time
and t2.tx_time - t1.tx_time < interval '2 hours'
and t1.tx_country != t2.tx_country
