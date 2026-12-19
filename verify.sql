-- Expected in the original rejection test: 0 sales, 1 rejection.
SELECT
  (SELECT COUNT(*) FROM public.retail_transactions
   WHERE transaction_id = 'TEST-20261218-007') AS transaction_count,
  (SELECT COUNT(*) FROM public.transaction_error_logs
   WHERE transaction_id = 'TEST-20261218-007'
     AND error_type = 'Validation Error') AS rejection_log_count;

-- Expected in the original retry test: 1 sale, 149.97 revenue, 1 duplicate.
SELECT COUNT(*) AS sales, SUM(calculated_revenue) AS revenue,
       (SELECT COUNT(*) FROM public.transaction_error_logs
        WHERE transaction_id = 'TEST-20261217-002'
          AND error_type = 'DUPLICATE_TRANSACTION') AS duplicates
FROM public.retail_transactions
WHERE transaction_id = 'TEST-20261217-002';
