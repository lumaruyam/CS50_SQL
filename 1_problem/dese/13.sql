SELECT "districts"."name", "expenditures"."per_pupil_expenditure", "staff_evaluations"."needs_improvement" FROM "districts"
JOIN "expenditures" ON "expenditures"."district_id" = "districts"."id"
JOIN "staff_evaluations" ON "staff_evaluations"."district_id" = "districts"."id"
WHERE "districts"."type" = 'Public School District' AND "per_pupil_expenditure" <= (
    SELECT AVG("per_pupil_expenditure") FROM "expenditures"
) AND "needs_improvement" <= (
    SELECT AVG("unsatisfactory") FROM "staff_evaluations"
)ORDER BY "needs_improvement" ASC, "per_pupil_expenditure" ASC;
