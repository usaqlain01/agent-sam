# Agent Sam — Resume Pipeline & Progressive Automation

An AI-assisted resume tailoring system that transforms a comprehensive career knowledge base into targeted, ATS-optimized resumes. Designed to scale from manual operation (v0.3) into a fully automated CrewAI agentic workflow (v1.0).

## Philosophy

- **Selection, not fabrication** — AI selects relevant bullets from factual career data; it never invents
- **Progressive automation** — Start manual, replace one human task at a time with an agent
- **Ship today, automate tomorrow** — First application goes out before the pipeline is "done"

## Architecture

```
Input:  Job Description
  ↓
Process: JD Analysis → Knowledge Base Match → Bullet Selection → Assembly → Human Review
  ↓
Output: Tailored resume.docx + cover_letter.pdf
```

## Current Version: v0.3 ("Two Master Agents")

- **Master Agent Sam**: Finds jobs, reviews output, applies
- **Master Agent OPPI (Claude)**: Analyzes JDs, tailors resumes, tracks applications

## Directory Structure

```
agent-sam/
├── data/resume.json          # Career knowledge base
├── templates/                # Variant assembly instructions
├── docs/                     # Mission docs & research
├── output/                   # Generated resumes (.gitignored)
├── agents/                   # CrewAI agents (v0.5+)
├── tracking.md               # Application log
└── README.md
```

## Getting Started

See `docs/HANDOFF.md` for full mission context, architecture decisions, and operating protocol.

## Version Roadmap

| Version | Milestone |
|---------|-----------|
| v0.3 | Manual operation with Claude assistance |
| v0.4 | JD Analyzer agent |
| v0.5 | Resume Matcher agent |
| v0.6 | Document Generator agent |
| v0.7 | Job Scout agent |
| v1.0 | Full pipeline with orchestrator |
