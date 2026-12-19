# Retail transaction automation

**Brittany Jones · UStack Solutions**  
PowerShell · Make · Webhooks · Neon PostgreSQL · SQL

A retailer receives the same $149.97 order twice. How much revenue should appear in the sales table? In this prototype, the answer stayed at **$149.97**. A separate test showed that an invalid order left a record for review without entering sales.

## How I built it

I sent fictional JSON orders from PowerShell to a Make webhook. A router checked each order. For eligible sales, Make multiplied quantity by unit price and attempted to insert the result into PostgreSQL. The fallback route recorded failed validation in a separate error table. A database duplicate error triggered its own logging path so a retry could be investigated.

## How I checked the results

I queried the sales and error tables independently by transaction ID. This let me distinguish a correctly logged rejection from an order that simply disappeared.

| Test | Sales rows | Evidence |
| --- | ---: | --- |
| Resubmitted order TEST-20261217-002 | 1 | $149.97 total revenue and one duplicate log |
| Invalid order TEST-20261218-007 | 0 | One validation error log |

![Neon SQL result showing zero sales and one validation error](neon-rejection.png)

[Read the verification queries](verify.sql). They inspect existing records and do not submit orders. The IDs refer to the original test runs.

## Troubleshooting

When an insert failed unexpectedly, I compared the submitted payload with the Make execution input and checked the webhook queue. An incomplete queued request was missing a customer ID. That finding showed why matching the request to the execution matters before retrying an order.

## Scope

This case study documents a prototype using simulated orders. It includes verification SQL and a screenshot. A live deployment would also need retailer-specific refund rules, authentication checks and a process for resolving exceptions.
