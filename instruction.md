Please analyze the Combined Log Format file at `/app/access.log` and write the result to `/app/report.json`.

The output must be a JSON object in this exact form: `{"total_requests": <integer>, "unique_ips": <integer>, "top_path": <string>}`. Do not include additional fields. Treat the first whitespace-delimited token of each record as the client IP. Treat the request-target token between the HTTP method and protocol in the quoted request as the requested path.

1. `/app/report.json` is valid JSON containing exactly the keys `total_requests`, `unique_ips`, and `top_path`; the first two values are JSON integers and `top_path` is a JSON string.
2. `total_requests` equals the number of non-empty log records.
3. `unique_ips` equals the number of distinct client IP addresses across non-empty records.
4. `top_path` equals the most frequently requested path; if multiple paths have the same highest count, use the one whose first request appears earliest in the log.
