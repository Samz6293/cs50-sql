SELECT "districts"."name" AS "district",
"schools"."name" AS "school",
"staff_evaluations"."needs_improvement" 
FROM "districts"
JOIN "schools" ON "schools"."district_id" = "districts"."id"
JOIN "staff_evaluations" ON "staff_evaluations"."district_id" = "districts"."id"
WHERE "needs_improvement" < 1
ORDER BY "needs_improvement"
LIMIT 10;
