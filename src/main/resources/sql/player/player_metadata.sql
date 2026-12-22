SELECT distinct 
    r.name as Name, 
    r.`year` as Class, 
    team.name as "Committed To",
    position as Pos, 
    r.height as Height,
    r.weight as Weight,
    stateprovince as State, 
    ranking as Ranking, 
    stars as Stars, 
    rating as Rating
FROM recruitingplayer r
LEFT JOIN playergamestat pgs ON r.athleteid = pgs.playerid
JOIN team on team.teamid = r.committedtoteamid
WHERE r.athleteid = ?
ORDER BY r.year asc
limit 1;