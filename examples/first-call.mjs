// Your first call: which organization and scopes does this key have?
// Usage: OPSBRAIN_API_KEY=obk_... node first-call.mjs   (Node 18 or later)
const api = process.env.OPSBRAIN_API_URL ?? 'https://app.opsbrain.io/api/v1';

const response = await fetch(`${api}/me`, {
  headers: {
    Authorization: `Bearer ${process.env.OPSBRAIN_API_KEY}`,
    Accept: 'application/json',
  },
});

if (!response.ok) {
  console.error(response.status, await response.text());
  process.exit(1);
}

const { data } = await response.json();
console.log(data.organization.name, data.key.scopes);
