select t1.tx_id, t1.client_id, t1.amount, c1.avg_check_30d, t1.tx_country, c1.home_country, t1.tx_time, t1.mcc, t1.status, 
ROUND(t1.amount/NULLIF(c1.avg_check_30d, 0), 2) as rat_to_avg
from transactions as t1
join clients as c1 on t1.client_id=c1.client_id
where t1.amount > c1.avg_check_30d * 2
and (
t1.tx_country != c1.home_country 
or extract(hour from t1.tx_time) > 21 
or extract(hour from t1.tx_time) < 5
)
