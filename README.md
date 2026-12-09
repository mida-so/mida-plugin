<p align="center">
  <img src="assets/logo.png" alt="Mida" width="220">
</p>

<h3 align="center">Test everything. Personalize everyone.</h3>

<p align="center">
  <a href="https://www.mida.so">Website</a> ·
  <a href="https://app.mida.so">Dashboard</a> ·
  <a href="https://github.com/mida-so/api-docs">API docs</a>
</p>

---

# Mida plugin

Run A/B tests and personalizations on your own website, from your coding agent.

[Mida](https://www.mida.so) is an A/B testing and personalization platform. A
small JavaScript tag on your site puts visitors into variants and reports
conversions. This plugin connects your agent to your Mida account, so you can
build a test, launch it, read the result, conclude it, and roll the winner out
without switching tabs.

```
"What's running on the pricing page right now?"
"Create a test for a shorter signup form and preview variant B"
"Has the homepage hero test reached significance yet?"
"Conclude experiment #208, variant B won, we're shipping it"
```

## Install

**Claude (claude.ai and Claude Desktop)**: add [Mida A/B Testing](https://claude.ai/directory/mida-a-b-testing) from the
Claude connector directory. Claude Code picks it up too when you're signed in
with the same Claude account.

**Gemini CLI**

```
gemini extensions install https://github.com/mida-so/mida-plugin
```

**Codex**

```
codex plugin marketplace add mida-so/mida-plugin
codex plugin install mida-so
```

**Claude Code**

```
claude plugin marketplace add mida-so/mida-plugin
claude plugin install mida-so@mida
```

**Any MCP client**, point it at the hosted server:

```json
{ "mcpServers": { "mida": { "type": "http", "url": "https://mcp.mida.so/mcp" } } }
```

Per-client setup instructions live at [mida.so/mcp](https://www.mida.so/mcp).

The `marketplace add` commands work because this repo is its own single-plugin
marketplace: it carries `.claude-plugin/marketplace.json` for Claude and
`.agents/plugins/marketplace.json` for Codex alongside the per-client manifests.

Listings for Grok Build and Cursor are in review. Once they land, it's
`/plugin install mida-so` in either one.

On first use your client opens a browser to sign in to Mida with OAuth. The MCP
server needs no API key and writes nothing to your machine. The `mida-setup`
skill is different: it works in your codebase with an API key (see below).

You need a [Mida account](https://www.mida.so) and the Mida tag installed on the
site you want to test. Ask your agent for the install snippet once you're
connected.

## What's in the box

**MCP server.** The hosted [Mida MCP server](https://mcp.mida.so/mcp), covering
experiments (create, launch, update, conclude, reopen), results and statistics,
goals and custom events, hypotheses, exclusion groups, personalization
campaigns, project configuration, and team access.

**Skills**

| Skill | Covers |
|---|---|
| `mida` | Entry point: picking the right project, reading Bayesian vs. frequentist results, and the order of operations for concluding a test and serving a winner |
| `mida-experiments` | The workflow: hypothesis, variants, goal, preview, launch, then calling the result |
| `mida-setup` | Starting from nothing in a codebase: create the account with one emailed code, install the tag or a server-side SDK, confirm data arrives, and get a first draft ready |

The skills are here because a few Mida behaviours are easy to get wrong from the
tool schemas alone. An experiment's display number is not its API id. A
concluded test stops serving even while its status still reads active. Setting a
test's status clears a conclusion written before it. Each one is documented with
the correct sequence.

## Network and credentials

The plugin has two parts that behave differently: the MCP server with the
`mida` and `mida-experiments` skills, and the `mida-setup` skill.

| | MCP server, `mida`, `mida-experiments` | `mida-setup` skill |
|---|---|---|
| **Endpoints called** | `https://mcp.mida.so/mcp`, the hosted Mida MCP server. It reaches Mida's API server-side. | Mida's REST API directly: `https://api-us.mida.so` or `https://api-eu.mida.so`, depending on the account's region. |
| **Credentials** | OAuth to your Mida account, handled by the MCP client. No API keys, no environment variables, no local credential files. | A Mida API key and project key. The agent stores them as `MIDA_API_KEY`, `MIDA_PROJECT_KEY` and `MIDA_REGION` in your project's secret store or a gitignored `.env`. |
| **Local execution** | None. | The agent runs `curl` against the API, and may run `npx mida-cli` (Node 18+), which writes the keys to `.env`. It edits your code to add the Mida tag or a server-side SDK when you ask it to. |
| **Account creation** | None. | Only when you ask, and only after you confirm the email address and agree to Mida's terms. |
| **Scope** | Your own Mida organizations and projects: reads and writes experiment configuration, reads result data. | The same, through the REST API, for the project the key belongs to. |
| **Live changes** | Launching, pausing, concluding or editing a live test needs your explicit yes. | The skill tells the agent to ask before launching, but the REST API itself does not enforce it. |
| **Telemetry** | None beyond the API calls themselves. | None beyond the API calls themselves. |

The plugin ships no hooks and no scripts of its own. Everything it runs is in
the Markdown skills, where you can read it.

## About Mida

[Mida](https://www.mida.so) is A/B testing and personalization in one engine.
Testing answers which version works. Personalization answers who it works for.
Both run as real variants in a real test, so personalization is something you
can actually prove rather than take on faith.

- [A/B testing](https://www.mida.so) on any site, with a tag that loads in about 20ms
- [Mida dashboard](https://app.mida.so) for results, goals, and rollouts
- [Public API docs](https://github.com/mida-so/api-docs)

## License

MIT, see [LICENSE](LICENSE).
