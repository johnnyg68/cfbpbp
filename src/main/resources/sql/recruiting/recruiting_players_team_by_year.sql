SELECT distinct 
    year as Year, 
    name as Name, 
    position as Position, 
    stateprovince as State, 
    ranking as Ranking, 
    stars as Stars, 
    rating as Rating, 
    CASE
        WHEN pgs.playerid IS null THEN ''
        ELSE athleteid
    END as AthleteId
FROM recruitingplayer r
LEFT JOIN playergamestat pgs ON r.athleteid = pgs.playerid
WHERE r.committedtoteamid = :committedtoteamid
ORDER BY r.year DESC, r.rating DESC;