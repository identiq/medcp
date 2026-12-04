# Claude API: the Messages API's MCP connector (Python, anthropic package).
# Set MEDCP_API_KEY next to ANTHROPIC_API_KEY. Each tool call the model makes counts as one request.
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
