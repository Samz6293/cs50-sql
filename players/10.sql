SELECT "first_name", "last_name", 
"birth_country" AS "Nationality" FROM "players"
WHERE "birth_month" = 2 AND "birth_year" LIKE '197%' 
ORDER BY "first_name", "last_name";