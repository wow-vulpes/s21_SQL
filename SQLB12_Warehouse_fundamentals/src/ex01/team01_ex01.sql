insert into currency values (100, 'EUR', 0.85, '2022-01-01 13:29');
insert into currency values (100, 'EUR', 0.79, '2022-01-08 13:29');

create or replace function currency_conversion(in money numeric,
                                    in balance_updated timestamp,
                                    currency_id bigint)
returns numeric as $$
declare 
    past_rate numeric;
    future_rate numeric;
    target_date timestamp;
begin
    target_date := balance_updated + interval '1 day';

    select rate_to_usd into past_rate
    from currency
    where id = currency_id and updated < target_date
    order by updated desc
    limit 1;

    if past_rate is null then
        select rate_to_usd into future_rate
        from currency
        where id = currency_id and updated > target_date
        order by updated asc
        limit 1;

        if future_rate is not null then return future_rate * money;
        else return null;
        end if;
    else
        return past_rate * money;
    end if;
    

end;
$$ language plpgsql;

select
    coalesce("user".name, 'not defined') as name,
    coalesce("user".lastname, 'not defined') as lastname,
    (select name from currency where id = balance.currency_id limit 1) as currency_name,
    currency_conversion(balance.money,
                        balance.updated,
                        balance.currency_id)::real as currency_in_usd
from balance
left join "user" on "user".id = balance.user_id
where balance.currency_id in (select id from currency)
order by 1 desc, 2 asc, 3 asc