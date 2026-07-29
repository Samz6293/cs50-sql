SELECT "salary", "year" FROM "salaries"
WHERE "player_id" = ( 
SELECT "id" FROM "Players" WHERE
"first_name" = 'Cal' AND "last_name" = 'Ripken')
ORDER BY "year" DESC;
