<h1 align="center">Marky Skills</h1>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache%202.0-blue.svg" alt="License"></a>
  <img src="https://img.shields.io/badge/skills-16-brightgreen" alt="16 skills">
  <a href="https://agentskills.io"><img src="https://img.shields.io/badge/format-Agent%20Skills-5865F2" alt="Agent Skills format"></a>
  <a href="https://github.com/Marky-Team/marky-skills/issues"><img src="https://img.shields.io/github/issues/Marky-Team/marky-skills.svg" alt="Issues"></a>
</p>

<p align="center"><b>Describe the posts. Marky ships them. Built for agents.</b></p>

<p align="center">
  <a href="#install">Install</a> |
  <a href="#skills">Skills</a> |
  <a href="https://app.mymarky.ai">Marky App</a> |
  <a href="https://docs.mymarky.ai">API Docs</a> |
  <a href="#contributing">Contributing</a>
</p>

Marky Skills gives your agent the ability to automate your social media. Out of
the box it can create content: posts, graphics, and videos in your brand style.
Upload and post it yourself, or sign up for a [Marky](https://app.mymarky.ai)
account to publish straight from your agent, optimize based on what's working,
and so much more.

## Install

You'll need both the MCP & Skills.

### ChatGPT

ChatGPT takes the MCP on its own (no skills).

1. Go to [chatgpt.com](https://chatgpt.com) (connect only works on web)
2. Turn on Developer mode (Settings → Security and login)
3. Go to Plugins
4. Click +
5. Paste `https://api.mymarky.ai/api/mcp` as the URL
6. Click Create

(video coming soon!)

### Claude Code

CC and Cowork support `plugins` which package both MCP and Skills.

```
/plugin marketplace add Marky-Team/marky-skills
/plugin install marky@marky-skills
```

### Claude Cowork / Desktop

1. Click **Plugins** in the left sidebar
2. Click **Add** (top right), then **Add marketplace**
3. Add the `Marky-Team/marky-skills` marketplace
4. Add the Marky plugin
5. Click **Connect** on the Marky connector
6. Click **Allow**

Watch the 4-minute install:

https://github.com/user-attachments/assets/06e1f9c7-cb18-4c18-914e-a1d93655dc10


### Codex

Codex supports `plugins` too, so you get the MCP and the skills in one step.

```
codex plugin marketplace add Marky-Team/marky-skills
codex plugin add marky@marky-skills
```

Then sign in when Codex prompts you.


### Other agent (OpenClaw, Hermes, ...)

Install the skills:

```bash
npx skills add marky-team/marky-skills -g
```

Install the mcp: `https://api.mymarky.ai/api/mcp`

### Keep it up to date

The skills track Marky's API. When the API changes shape, an old copy of the skills can
send fields Marky no longer accepts (for example, since 0.18.0 the brand lives in two
documents, `strategy` and `design_style`, and the old tone / palette / font / logo fields
are rejected). If Marky answers "update the Marky plugin to the latest version", or a session
says a newer version is available, update where you installed it, then **start a new session**
(a plugin only loads when a session starts):

- Claude Code on your computer: `claude plugin marketplace update marky-skills`, then
  `claude plugin update marky@marky-skills` (or `/plugin marketplace update marky-skills`
  then `/plugin update marky@marky-skills` in a prompt)
- claude.ai, Claude Cowork / Desktop (synced plugins): click **Plugins** in the left sidebar,
  then **Add** (top right), then **Manage marketplaces**. Click the **...** next to
  `marky-skills` and choose **Check for updates**. Turn on **Sync automatically** in the same
  menu and it stays current by itself. A cloud session can't update the plugin itself.
- Codex: `codex plugin marketplace upgrade marky-skills`, then `codex plugin add marky@marky-skills`.
  You don't need to disconnect and reconnect Marky.
- Other agents: re-run `npx skills add marky-team/marky-skills -g`

"Refresh the tool list" (or the Refresh button on a ChatGPT app) only reloads Marky's MCP
tools. It does not update the plugin's skills, so it won't fix this.


## Skills

Marky Skills ships **16 skills** agents load on demand. Read **`marky-api`** first —
it is the reference every other skill builds on (auth, base URL, endpoints, and
how to connect Marky's MCP server).

### Start here

| Skill | Example |
| :--- | :--- |
| **`marky-api`** | "Connect me to Marky" — the agent reads this first for auth, endpoints, and the MCP connection. |
| **`get-started`** | "Set me up" — brand-new account to a few on-brand drafts: workspace, brand kit, first social connected, first posts. |
| **`build-brand-kit`** | "`/build-brand-kit` for my website nike.com" |

### Create & schedule

| Skill | Example |
| :--- | :--- |
| **`schedule-posts`** | "Schedule this post for Friday at 9am on Instagram and LinkedIn" |
| **`plan-social-content`** | "Plan a week of posts for my business. Ask me what's coming up first." |
| **`create-post-graphic`** | "Turn these 4 steps into a branded diagram for the post" |
| **`create-post-countdown`** | "Make a countdown series for our July 30 launch" |
| **`create-post-from-image`** | "Here's a photo from the job site — make 3 posts out of it" |
| **`create-post-variations`** | "That review post did great — make 5 fresh variations" |
| **`create-post-video`** | "Make a short video post about our weekend sale" |
| **`create-post-clips`** | "Turn my YouTube webinar into short clips and schedule them" |

### Steer & measure

| Skill | Example |
| :--- | :--- |
| **`review-performance`** | "What were my top posts last month? Repurpose the best one." |
| **`suggest-topics`** | "Suggest 10 topics my audience would love" |
| **`manage-library`** | "Save this pricing sheet so Marky can reference it in posts" |

## Community

- Follow Marky: [Facebook](https://www.facebook.com/mymarkyai) · [Instagram](https://www.instagram.com/mymarky.ai/)
- Questions about your account, billing, or connected socials: support@mymarky.ai
- Bugs and feature requests: [GitHub Issues](https://github.com/Marky-Team/marky-skills/issues)
- Security reports: [SECURITY.md](SECURITY.md)

