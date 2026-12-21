# Write your MySQL query statement below
with cte as (
    select 
        stock_name,
        sum(case when operation = 'Buy' then price else 0 end ) as buy_price,
        sum(case when operation = 'Sell' then price else 0 end) as sell_price
    from Stocks
    group by stock_name 
)

select 
    stock_name,
    (sell_price - buy_price) as capital_gain_loss
from cte
