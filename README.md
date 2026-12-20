<div align="center">

# AI Dream Team

**100 specialised agent roles for Claude Code. Call any of them with `@AgentName`.**

[![License: MIT](https://img.shields.io/badge/License-MIT-0A0A0A.svg)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude_Code-compatible-0A0A0A.svg)](https://docs.anthropic.com/en/docs/claude-code)
![Agents](https://img.shields.io/badge/agents-100-0A0A0A.svg)

English · [Français](README.fr.md)

</div>

---

## What it is

A library of 100 role definitions for Claude Code, grouped in 5 domains. Each role sets a persona, a working method and an output format, so a request like `@PricingAgent` returns a pricing architecture and `@MeetingSummarizer` returns decisions and action items, every time in the same shape.

No server, no API key, no dependency: it is plain Markdown that Claude Code reads.

## Install

```bash
git clone https://github.com/BecreativeLTD/ai-dream-team.git
cd ai-dream-team
./install.sh
```

The installer copies `CLAUDE.md` to `~/.claude/`. **If you already have a `~/.claude/CLAUDE.md`, it is backed up first** (`CLAUDE.md.backup-<date>`), so nothing of yours is lost.

Prefer to keep your own config? Skip the installer and paste the sections you want from [`CLAUDE.md`](CLAUDE.md) into your project's `CLAUDE.md`.

## Use

```text
@TrendScout       What is moving in B2B payments this quarter?
@CopywriterAgent  Landing page for an HR SaaS aimed at SMB HR managers
@PricingAgent     Tier structure for a project management SaaS
@MeetingSummarizer  [paste a transcript]
@ChiefOrchestrator  Plan a full growth campaign and assign the agents
```

Without an `@` prefix, Claude answers normally.

## The 100 agents

| Domain | Agents | Examples |
|---|---|---|
| **Business** | 20 | `@MarketAnalyst`, `@CompetitorIntel`, `@BusinessPlanner`, `@FinancialModeler`, `@ProductStrategist`, `@PricingAgent`, … |
| **Intelligence** | 20 | `@ResearchAgent`, `@DataScientist`, `@PredictiveAgent`, `@NLPAgent`, `@BenchmarkAgent`, … |
| **Marketing** | 20 | `@TrendScout`, `@CopywriterAgent`, `@SEOAgent`, `@SocialMediaAgent`, `@GrowthHacker`, `@EmailMarketer`, … |
| **Operations** | 20 | `@ProjectManager`, `@MeetingSummarizer`, `@EmailAgent`, `@DataAnalyst`, `@ProcessOptimizer`, `@HRAgent`, … |
| **Tech** | 20 | `@ProductManager`, `@UXResearcher`, `@DesignCritic`, `@APIDocAgent`, `@CodeReviewer`, `@ArchitectAgent`, … |

Full definitions: [`agents/`](agents) (one Markdown file per agent) and [`agents/agents-config.json`](agents/agents-config.json).

## Structure

```text
ai-dream-team/
├── CLAUDE.md            # the file Claude Code loads: all 100 roles
├── agents/              # one file per agent, by domain
│   ├── marketing/  business/  operations/  tech/  intelligence/
│   └── agents-config.json
├── install.sh           # copies CLAUDE.md into ~/.claude (with backup)
└── dream-team.sh        # helper to list and look up agents
```

## Contributing

Issues and pull requests are welcome: a new role, a sharper method, a better output format. Keep one agent per file and follow the existing template (role, method, output, example).

## License

[MIT](LICENSE) © Becreative LTD · Made by the team behind [PURIST](https://www.purist.online)

---

<sub>Built by **Becreative LTD** · [Portfolio](https://becreativeltd.github.io) · [All projects](https://github.com/BecreativeLTD) · [PURIST](https://www.purist.online)</sub>
