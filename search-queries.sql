-- Final Search Query
SELECT title, url
FROM documents
WHERE to_tsvector(title || ' ' || content) @@ websearch_to_tsquery($1)
ORDER BY ts_rank(to_tsvector(title || ' ' || content), websearch_to_tsquery($1)) DESC;