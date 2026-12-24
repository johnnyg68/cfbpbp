-- Player recruiting data.
-- This is complicated by data inconsistencies between the player and recruitingplayer tables.
-- recruitingplayer.athleteid may be null
-- recruitingplayer.athleteid may not be null but has a value matching the wrong player.playerid
-- recruitingplayer.name cannot be guaranteed to be unique.

-- Expected behavior:
-- Scenario	| Result
-- ID and name match | Return recruiting record
-- ID matches but name differs; one name match exists |	Return name match
-- ID matches but name differs; multiple name matches exist | Return no records
-- ID does not match; one name match exists	| Return name match
-- ID does not match; multiple name matches exist | Return no records
-- No ID or name match | Return no records

SELECT
    p.playername AS Name,
    r.`year` AS Class,
    COALESCE(t.name, r.committedTo) AS `Committed To`,
    r.position AS Position,
    r.height AS Height,
    r.weight AS Weight,
    r.stateprovince AS State,
    r.ranking AS Ranking,
    r.stars AS Stars,
    r.rating AS Rating
FROM (
    SELECT DISTINCT
        playerid,
        playername
    FROM player
    WHERE playerid = ?
) p
JOIN recruitingplayer r
    ON LOWER(TRIM(r.name)) = LOWER(TRIM(p.playername))
LEFT JOIN team t
    ON t.teamid = r.committedtoteamid
WHERE
    (
        -- First priority: matching ESPN and CFBD IDs,
        -- with matching names as an additional validation.
        r.athleteid = p.playerid
        AND LOWER(TRIM(r.name)) = LOWER(TRIM(p.playername))
    )
    OR
    (
        -- Fallback: use name only when no valid ID-and-name
        -- match exists and the name identifies exactly one record.
        NOT EXISTS (
            SELECT 1
            FROM recruitingplayer r2
            WHERE r2.athleteid = p.playerid
              AND LOWER(TRIM(r2.name)) = LOWER(TRIM(p.playername))
        )
        AND (
            SELECT COUNT(*)
            FROM recruitingplayer r3
            WHERE LOWER(TRIM(r3.name)) = LOWER(TRIM(p.playername))
        ) = 1
    );