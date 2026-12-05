# MedCP

**MedCP, the free MCP server for PubMed by IDENTIQ.**

MedCP is a free MCP server and REST API, published by IDENTIQ (France), that gives AI assistants and agents 33.8 million MEDLINE/PubMed articles with their abstracts, the full text of 8.1 million of them, more than 600,000 clinical trials and medicine information from the FDA and the EMA, updated every day, and more than 19,000 clinical guidelines. Every one of its more than 11 million open-access articles can be found by meaning, not only by keywords.

MedCP is not run or endorsed by the U.S. National Library of Medicine (NLM), PubMed, ClinicalTrials.gov, the FDA, the EMA or any other source of its data.

MedCP is a hosted service: you connect to it over a URL, with a free key or, over MCP, without one within a small free allowance. This repository holds its documentation and ready-to-paste examples. It does not hold the server's code: the MedCP server is not open source.

- Website: [medcp.app](https://medcp.app/?utm_source=github-repo&utm_medium=listing&utm_campaign=launch-2026-12)
- Developers: [medcp.app/developers](https://medcp.app/developers?utm_source=github-repo&utm_medium=listing&utm_campaign=launch-2026-12)
- Free key: [medcp.app/developers#signup](https://medcp.app/developers?utm_source=github-repo&utm_medium=listing&utm_campaign=launch-2026-12#signup)
- For language models: [medcp.app/llms.txt](https://medcp.app/llms.txt)

## Connect

- MCP endpoint: `https://api.medcp.app/mcp` (streamable HTTP, stateless, JSON responses)
- REST API: `https://api.medcp.app/v1` (JSON over HTTPS; call it from a server or a script, not from a web page on another site)
- With a key, for both: the header `Authorization: Bearer <key>`; keys start with `medcp_` (keys created before 2 December 2026 have another prefix and keep working: send them unchanged)
- Without a key: the MCP endpoint (not the REST API) also answers, within a small free daily allowance per network (an IP address, or an IPv6 /64), shared by everyone on it, within a cap for all networks together, and one shared by every claude.ai user and Anthropic's other hosted clients; searches are reranked within a small budget, and full texts come only from the PMC Article Datasets. Once it is used up, each tool result says so, with a link to a free key, until 00:00 UTC. Each call without a key is kept 12 months, its query included (privacy: https://medcp.app/privacy): no patient's name or anything that identifies a person in a query.
- Free key: https://medcp.app/developers#signup. Enter an email address, open the link it receives (valid 30 minutes, usable once), create the key, which is shown once. One key per email address.
- Clients: claude.ai and the Claude desktop app (a custom connector with the MCP endpoint and a request header `Authorization` whose value is `Bearer <key>`, or No sign-in for the free allowance; mcp-remote for the desktop app where a connector cannot be added), Claude Code, Codex CLI, the Claude API (MCP connector), the OpenAI API (remote MCP tool), and other clients with a streamable-HTTP server entry. ChatGPT cannot send a key: on the plans that allow custom MCP servers it should work without one, within the free allowance of the network ChatGPT calls from, shared with ChatGPT's other users behind it; not tested.

## What is in it

| | |
| --- | --- |
| Articles | 33.8 million MEDLINE/PubMed articles with their abstracts |
| Full texts | 8.1 million |
| Open access | more than 11 million open-access articles, every one searchable by meaning |
| Clinical trials | more than 600,000 |
| Medicines | more than 262,000 US labels and the product information of more than 2,300 medicines authorized in the EU |
| Clinical guidelines | more than 19,000 documents that are not in PubMed |

Article count of 31 October 2026. Updated every day.

- Articles: every MEDLINE citation, with title, abstract, authors, journal, dates, MeSH headings and publication types; citation counts and retraction flags for most. Retracted articles are left out of searches unless asked for.
- Full texts: 4.7 million from NLM's PMC Article Datasets, with their figures, and 3.3 million more extracted by machine from open-access copies; each with its licence, which governs reuse.
- Clinical trials: the registry records of more than 600,000 studies, searchable by condition, treatment, status, phase, country and more, and linked to the articles that report them.
- Medicines: more than 262,000 US labels and the product information of more than 2,300 medicines authorized in the EU.
- Clinical guidelines: more than 19,000 documents that are not in PubMed, with their full text.
- Every result gives the date of its data. Cite articles by PMID with their PubMed address, `https://pubmed.ncbi.nlm.nih.gov/{pmid}/`.

### How it differs from PubMed or Europe PMC

The programming interfaces of PubMed (E-utilities) and Europe PMC search by keywords, and miss articles that answer the question in other words. MedCP also searches by meaning, across all of its more than 11 million open-access articles. Europe PMC also searches inside full texts; MedCP searches titles and abstracts, then reads the full text of the articles it finds. Neither PubMed nor Europe PMC is involved in MedCP.

## Quick start

Without a key, leave the header out and the MCP server still answers, within a small free allowance a day. A free key gives 10,000 calls a day: [medcp.app/developers#signup](https://medcp.app/developers?utm_source=github-repo&utm_medium=listing&utm_campaign=launch-2026-12#signup). In the examples below, replace `<your key>` with it. The same steps, with your key already filled in, are on the page the sign-up link opens.

### claude.ai and the Claude desktop app

1. **Open your connectors.** On claude.ai: Customize, then Connectors ([claude.ai/customize/connectors](https://claude.ai/customize/connectors)). If MedCP is already there (added without a key, or with an old key), remove it first (its menu, Remove): a connector cannot be edited. Click Add, then Add custom connector.
2. **Enter the name and the address.** Name: `MedCP`. Remote MCP server URL: `https://api.medcp.app/mcp`. Click Continue.
3. **Add your key as a request header.** Claude may select No sign-in and mark it Detected. Without a key you get only the small free allowance shared by all claude.ai users; your key gives you 10,000 calls a day. If the Sign-in method menu offers API key, choose it, paste only your key (without Bearer), and set Send as to Authorization: Bearer. Otherwise, under Request headers, enter `Authorization` as the header name, enter `Bearer <your key>` as the value (Bearer, a space, then your key) and mark it Required.
4. **Click Add**, then Connect if it shows. The key cannot be edited later: to change it, remove the connector and add it again.
5. **Turn it on in a chat.** Click the + button in the message box, then Connectors, and turn MedCP on. The Claude desktop app uses the same connectors.

The free Claude plan allows one custom connector. On Team and Enterprise plans, only an Owner can add it, for the whole organization.

### Claude desktop app without a connector (Mac and Windows)

1. **Install Node.js, if you do not have it.** A free program the Claude app uses to reach MedCP. Download the LTS version and install it: [nodejs.org/en/download](https://nodejs.org/en/download).
2. **Open the Claude configuration file.** In the Claude app: Settings, Developer, Edit Config. Open `claude_desktop_config.json` with a text editor (TextEdit on a Mac, Notepad on Windows).
3. **Paste the configuration.** If the file is empty or holds only `{}`, replace it all with the text below. If it lists other servers, add only the "medcp" part inside "mcpServers".

   ```json
   {
     "mcpServers": {
       "medcp": {
         "command": "npx",
         "args": [
           "-y",
           "mcp-remote",
           "https://api.medcp.app/mcp",
           "--header",
           "Authorization:${AUTH_HEADER}"
         ],
         "env": {
           "AUTH_HEADER": "Bearer <your key>"
         }
       }
     }
   }
   ```

   No space after "Authorization:": it is on purpose, for Windows.
4. **Save the file, then restart Claude.** Quit Claude completely (on a Mac: Claude menu, Quit Claude) and open it again.
5. **Try it.** Ask Claude: “Use MedCP to find trials of vitamin D and fractures, read the methods of the largest one, and give the PMIDs.”

File: [examples/claude_desktop_config.json](examples/claude_desktop_config.json)

### Claude Code

1. **Open a terminal.** On a Mac: the Terminal app. On Windows: PowerShell.
2. **Paste this command and press Enter.** It adds MedCP to this project; add `--scope user` at the end for every project.

   ```sh
   claude mcp add --transport http medcp https://api.medcp.app/mcp --header "Authorization: Bearer <your key>"
   ```
3. **Check.** Run `claude mcp list`, or `/mcp` in Claude Code: medcp shows as connected.

### Codex CLI

1. **Store your key in your shell profile.** Add this line at the end of `~/.zshrc` on a Mac, or `~/.bashrc` on Linux.

   ```sh
   export MEDCP_API_KEY="<your key>"
   ```
2. **Declare the server for Codex.** Add these lines to `~/.codex/config.toml` (create it if needed).

   ```toml
   [mcp_servers.medcp]
   url = "https://api.medcp.app/mcp"
   bearer_token_env_var = "MEDCP_API_KEY"
   ```
3. **Open a new terminal and start Codex.** A new terminal reads your key from the profile.

### Claude API or OpenAI API

Set `MEDCP_API_KEY` in your program's environment, next to `ANTHROPIC_API_KEY` or `OPENAI_API_KEY`.

```sh
export MEDCP_API_KEY="<your key>"
```

Claude API: Python, with the anthropic package: the Messages API's MCP connector.

```python
import os
import anthropic

client = anthropic.Anthropic()

response = client.beta.messages.create(
    model="claude-opus-5-5",
    max_tokens=4096,
    betas=["mcp-client-2025-11-20"],
    mcp_servers=[{
        "type": "url",
        "url": "https://api.medcp.app/mcp",
        "name": "medcp",
        "authorization_token": os.environ["MEDCP_API_KEY"],
    }],
    tools=[{"type": "mcp_toolset", "mcp_server_name": "medcp"}],
    messages=[{
        "role": "user",
        "content": "Does vitamin D supplementation prevent fractures in older adults? Cite PMIDs.",
    }],
)
print("".join(b.text for b in response.content if b.type == "text"))
```

Or the OpenAI API: Python, with the openai package, in the Responses API.

```python
import os
from openai import OpenAI

client = OpenAI()

response = client.responses.create(
    model="gpt-6-astra",
    tools=[{
        "type": "mcp",
        "server_label": "medcp",
        "server_url": "https://api.medcp.app/mcp",
        "authorization": os.environ["MEDCP_API_KEY"],
        "require_approval": "never",
    }],
    input="Does vitamin D supplementation prevent fractures in older adults? Cite PMIDs.",
)
print(response.output_text)
```

Each tool call the model makes counts as one request. With the OpenAI API, require_approval "never" lets the model call the tools without asking; the tools only read data.

Files: [examples/claude_api.py](examples/claude_api.py), [examples/openai_api.py](examples/openai_api.py)

### Other clients

Cursor and VS Code take the same address and header, or the address alone within the free allowance. ChatGPT cannot send a key: on the plans that allow custom MCP servers (Business, Enterprise and Edu, and Pro for read-only tools such as MedCP's), it should work without one, within the free allowance of the network ChatGPT calls from, shared with ChatGPT's other users behind it, but we have not tested it.

## Tools

Each tool call counts as one request; initialize, tools/list and ping do not count.

| Tool | What it does |
| --- | --- |
| `search_pubmed` | Finds articles with their abstracts: by meaning and keywords together (hybrid, the default), by keywords only (bm25) or by meaning only (vector). Takes PubMed search syntax and filters on MeSH headings, publication types, dates, languages, journals and their impact factor, trial registry numbers, open access and full text; sorts by relevance, date or citations; by default, reranks the first 100 results of a free-text search sorted by relevance, within the daily rerank quota. |
| `get_articles` | Reads up to 20 full records by PMID, or the full text of one article a page at a time, whole or by section, with its licence. |
| `get_figure` | Returns figures of a full text as images, such as forest plots and survival curves. |
| `lookup_mesh` | Finds MeSH descriptors and publication types, with their identifiers, tree numbers and synonyms, to build precise filters. |
| `lookup_drug` | Finds a medicine in the data of the FDA and the EMA by name or code: substances, US applications, labels, products, shortages and recalls; EU medicines, shortages and safety communications. |
| `read_drug_label` | Reads a US label or an EU product information, section by section. |
| `search_guidelines` | Searches clinical guidelines, health technology assessments and opinions on medicines and devices by passage, with the page and the PDF link. Mostly in French; ask in French or English. |
| `get_guideline` | Reads one guideline publication: its documents and their text, a page at a time. |
| `search_trials` | Searches the clinical studies of ClinicalTrials.gov by condition, treatment, status, phase, sponsor, country, age and dates, each with the MEDLINE articles that give its number; or reads up to 10 study records by NCT number (design, eligibility basics, primary outcomes, summary). |

Every result gives the date of its data and the attribution of its source. Trials, citation counts and retraction flags come with the articles; retracted articles are left out unless asked for.

## REST API

The same data and the same key; the REST API always needs one. `X-Quota-Limit` and `X-Quota-Remaining` give your count for the day.

```sh
curl -sG https://api.medcp.app/v1/search \
  -H "Authorization: Bearer $MEDCP_API_KEY" \
  --data-urlencode "q=does vitamin D supplementation prevent fractures in older adults" \
  -d mode=hybrid -d limit=3 -d abstracts=true
```

The REST search defaults to keywords only, 20 results and no abstracts; this request changes all three. More requests: [examples/rest.sh](examples/rest.sh).

| Route | What it returns |
| --- | --- |
| `GET /v1/search`, `POST /v1/search` | The search of search_pubmed, with the same filters. Its defaults differ: keywords only (bm25), 20 results, no abstracts; add mode=hybrid and abstracts=true. |
| `GET /v1/articles/{pmid}` | One record. |
| `GET /v1/articles?pmids=…`, `POST /v1/articles/batch` | Up to 200 records in one request. |
| `GET /v1/articles/{pmid}/fulltext` | The full text, a page at a time, with its licence. |
| `GET /v1/articles/{pmid}/figures/{id}` | The image of one figure. |
| `GET /v1/drugs` | A medicine’s FDA and EMA data, by name or code. |
| `GET /v1/drugs/label` | A US label or an EU product information, by section. |
| `GET /v1/guidelines/search`, `POST /v1/guidelines/search` | The search of search_guidelines, with the same parameters; 10 publications and 3 passages each by default. |
| `GET /v1/guidelines/{id}` | One guideline publication, its documents and their text, a page at a time. |
| `GET /v1/trials/search`, `POST /v1/trials/search` | The search of search_trials, with its parameters and age_group; 20 studies by default, up to 100. |
| `GET /v1/trials/{nct}` | One study’s full record, with its MEDLINE articles. |
| `GET /health` | Without a key: whether the service is up, and the date of its data. |

Errors are JSON too. A 429 says when to try again in `Retry-After`.

```json
{
  "error": {
    "status": 429,
    "code": "quota_exceeded",
    "message": "daily quota of 10000 requests used up for this key; it resets at 00:00 UTC"
  },
  "meta": { … }
}
```

Call the API from your server or scripts: browsers block calls from other sites' pages. Keep the key out of public code.

## Limits

- Per key: 10,000 requests a day and 60 a minute, 100 reranked searches a day, 1,000 pages of full text or figures a day (over MCP a page holds up to 20,000 characters by default; REST pages are longer unless max_chars says otherwise). Counters reset at 00:00 UTC.
- A REST request or an MCP tool call counts as one request; initialize, tools/list and ping do not count. With a key, over a limit: HTTP 429 with Retry-After; without a key, a tool error with a link to a free key.
- Free of charge. Before any paid plan, key holders get at least 30 days' notice by email; without a key, the notice is published on https://medcp.app/.
- Allowed: agents, applications and research built on MedCP. Not allowed: bulk downloads or mirrors of the data, reselling access, personal data about identifiable people in queries. Terms: https://medcp.app/terms

Building something that needs more? Write to contact@medcp.app.

## Data sources and attribution

Sources: MEDLINE/PubMed (NLM), PMC Article Datasets, ClinicalTrials.gov, openFDA, European Medicines Agency.

- Attribution to keep with results: This service uses MEDLINE/PubMed data from the U.S. National Library of Medicine (NLM), National Institutes of Health. NLM is not responsible for this service and does not endorse or recommend it or any other product.
- MEDLINE/PubMed data: Courtesy of the U.S. National Library of Medicine.
- Full texts from PMC come from the PMC Article Datasets of the U.S. National Library of Medicine (NLM), National Institutes of Health (NIH NLM NCBI PubMed Central (PMC) Article Datasets on AWS). Articles are provided by their publishers or authors under the licence shown with each one; NLM is not responsible for this service and does not endorse it.
- Trial records come from ClinicalTrials.gov, the clinical study registry of NLM.
- US medicine data come from openFDA (U.S. Food and Drug Administration, CC0); the FDA does not endorse this service. EU medicine data and product information: source European Medicines Agency (EMA), reuse terms.

MedCP gives no medical advice: check the sources before relying on them.

## Links

- Home: https://medcp.app/
- Developers: https://medcp.app/developers
- Terms of use: https://medcp.app/terms
- Privacy policy: https://medcp.app/privacy
- Legal notice: https://medcp.app/legal
- Contact: contact@medcp.app
- Official MCP Registry entry: `app.medcp/medcp` (see [server.json](server.json))

## Licence

The files in this repository are under the MIT licence (see LICENSE). It covers this documentation and the examples only, not the MedCP service, its data or the MedCP name.
