    WITH lrtu(id, name, last_rate_to_usd, updated) AS (
    	SELECT c1.id, c1.name, c1.rate_to_usd AS last_rate_to_usd, c1.updated
    	FROM currency c1
    	WHERE c1.updated = (
        	SELECT MAX(c2.updated)
        		FROM currency c2
        		WHERE c2.name = c1.name
    		)
	), balance_sum(user_id, volume, type, currency_id) AS (
    	SELECT user_id, SUM(money) AS volume, type, currency_id
    	FROM balance
    	GROUP BY user_id, type, currency_id
	)
	
	SELECT COALESCE(u.name, 'not defined') AS name,
    	COALESCE(u.lastname, 'not defined') AS lastname,
    	bs.type,
    	bs.volume,
    	COALESCE(lrtu.name, 'not defined') AS currency_name,
    	COALESCE(lrtu.last_rate_to_usd, 1) AS last_rate_to_usd,
    	bs.volume * COALESCE(lrtu.last_rate_to_usd, 1) AS total_volume_in_usd
	FROM balance_sum bs
	LEFT JOIN "user" u ON u.id = bs.user_id
	LEFT JOIN lrtu ON lrtu.id = bs.currency_id
	ORDER BY name DESC, lastname, type;