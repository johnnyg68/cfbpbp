SELECT distinct 
    year as Year, 
    name as Name, 
    position as Position, 
    stateprovince as State, 
    ranking as Ranking, 
    stars as Stars, 
    rating as Rating, 
    CASE
        WHEN athleteid IS NULL OR LOWER(TRIM(CAST(athleteid AS CHAR))) = 'null' THEN ''
        ELSE athleteid
    END as AthleteId
FROM recruitingplayer as rp
where committedtoteamid = :committedtoteamid
order by year desc, rating desc;