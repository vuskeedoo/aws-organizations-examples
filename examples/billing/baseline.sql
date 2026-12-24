-- Point this at the Athena table provisioned for the export.
SELECT line_item_usage_account_id AS account_id,
       line_item_product_code AS service,
       COALESCE(NULLIF(resource_tags_user_team, ''), 'Unallocated') AS team,
       SUM(line_item_unblended_cost) AS unblended_usd
FROM billing.usage_by_resource
WHERE line_item_usage_start_date >= date_trunc('month', current_date - interval '1' month)
  AND line_item_usage_start_date < date_trunc('month', current_date)
GROUP BY 1, 2, 3
ORDER BY 4 DESC
