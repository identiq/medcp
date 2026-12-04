# Claude Code: adds MedCP to this project; add --scope user at the end for every project.
claude mcp add --transport http medcp https://api.medcp.app/mcp --header "Authorization: Bearer <your key>"

# Check: medcp shows as connected.
claude mcp list
