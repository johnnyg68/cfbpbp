-- defensive play explosiveness
select
	row_number() over (order by t.Pct asc) as '#',
	t.name as Team,
    t.teamid as TeamId,
    t.Plays as Plays,
    t.20plus as '20+',
    t.30plus as '30+',
    t.40plus as '40+',
    t.50plus as '50+',
    t.60plus as '60+',
    t.70plus as '70+',
    t.80plus as '80+',
    t.90plus as '90+',
    t.Pct as 'Pct of Plays > 20'
from(    
select
	team.name,
    team.teamid,
    count(*) as Plays,
    sum(play.playstatyardage >= 20) as 20plus,
    sum(play.playstatyardage >= 30) as 30plus,
    sum(play.playstatyardage >= 40) as 40plus,
    sum(play.playstatyardage >= 50) as 50plus,
    sum(play.playstatyardage >= 60) as 60plus,
    sum(play.playstatyardage >= 70) as 70plus,
    sum(play.playstatyardage >= 80) as 80plus,
    sum(play.playstatyardage >= 90) as 90plus,
    round(sum(play.playstatyardage >= 20) / count(*) * 100, 2) as Pct
FROM game FORCE INDEX (idx_year)
JOIN play FORCE INDEX (idx_gameid)
    ON play.gameid = game.gameid
JOIN team
    ON team.teamid = play.defenseteamid
JOIN conference conf
    ON conf.conferenceid = team.conferenceid
WHERE game.year = :year
  AND conf.division = 'FBS'
  AND play.playtypeid NOT IN
      (8, 12, 59, 65, 73, 20, 21, 52, 53)
GROUP BY team.teamid, team.name
) as t
