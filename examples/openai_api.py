# OpenAI API: MedCP as a remote MCP tool in the Responses API (Python, openai package).
# Set MEDCP_API_KEY next to OPENAI_API_KEY. Each tool call the model makes counts as one request.
# require_approval "never" lets the model call the tools without asking; the tools only read data.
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
