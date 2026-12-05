"""Your first call: which organization and scopes does this key have?

Usage: OPSBRAIN_API_KEY=obk_... python first_call.py   (needs `requests`)
"""

import os

import requests

API = os.environ.get("OPSBRAIN_API_URL", "https://app.opsbrain.io/api/v1")

response = requests.get(
    f"{API}/me",
    headers={
        "Authorization": f"Bearer {os.environ['OPSBRAIN_API_KEY']}",
        "Accept": "application/json",
    },
    timeout=10,
)
response.raise_for_status()
data = response.json()["data"]
print(data["organization"]["name"], data["key"]["scopes"])
