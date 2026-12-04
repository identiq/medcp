#!/bin/sh
# MedCP REST API: https://api.medcp.app/v1, the same key as MCP.
# export MEDCP_API_KEY="<your key>" first. Call it from a server or a script, not from a web page.

# Search. The REST search defaults to keywords only, 20 results and no abstracts;
# this request changes all three.
curl -sG https://api.medcp.app/v1/search \
  -H "Authorization: Bearer $MEDCP_API_KEY" \
  --data-urlencode "q=does vitamin D supplementation prevent fractures in older adults" \
  -d mode=hybrid -d limit=3 -d abstracts=true

# One record.
curl -s https://api.medcp.app/v1/articles/35939577 \
  -H "Authorization: Bearer $MEDCP_API_KEY"

# Up to 200 records in one request.
curl -s "https://api.medcp.app/v1/articles?pmids=35939577,22396920" \
  -H "Authorization: Bearer $MEDCP_API_KEY"

# The full text, a page at a time, with its licence.
curl -s https://api.medcp.app/v1/articles/35939577/fulltext \
  -H "Authorization: Bearer $MEDCP_API_KEY"

# A medicine's FDA and EMA data, by name or code.
curl -sG https://api.medcp.app/v1/drugs \
  -H "Authorization: Bearer $MEDCP_API_KEY" \
  -d name=metformin

# Without a key: whether the service is up, and the date of its data.
curl -s https://api.medcp.app/health
