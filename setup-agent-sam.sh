#!/bin/bash
# Agent Sam — Directory Scaffold
# Run this from wherever you want the project to live:
#   chmod +x setup-agent-sam.sh && ./setup-agent-sam.sh

echo "🚀 Creating Agent Sam directory structure..."

mkdir -p agent-sam/{data,templates,docs,output,agents/{config,tools}}

# Create .gitkeep for empty directories
touch agent-sam/output/.gitkeep
touch agent-sam/agents/config/.gitkeep
touch agent-sam/agents/tools/.gitkeep

# Create .gitignore
cat > agent-sam/.gitignore << 'EOF'
# Generated resumes (contain personal data)
output/*.docx
output/*.pdf
output/*.doc

# Environment & secrets
.env
.env.local
*.key

# Python
__pycache__/
*.pyc
.venv/
venv/

# Node (if used for doc generation)
node_modules/

# OS
.DS_Store
Thumbs.db

# IDE
.vscode/settings.json
.idea/
EOF

# Create README.md
cat > agent-sam/README.md << 'EOF'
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
EOF

# Create placeholder tracking.md
cat > agent-sam/tracking.md << 'EOF'
# Application Tracker — Agent Sam

| # | Date | Company | Role | Track | Variant | Status | Response | Notes |
|---|------|---------|------|-------|---------|--------|----------|-------|
| — | — | — | — | — | — | — | — | First application pending |
EOF

# Create placeholder template files
cat > agent-sam/templates/drupal.md << 'EOF'
# Drupal CMS Developer — Variant Template

## Professional Title
Senior Drupal Developer | CMS Solutions Architect

## Summary Variant
Lead with: 12+ years Drupal, federal delivery, security clearance, Oracle migration win, AI integration

## Skill Category Order
1. CMS & Drupal (Drupal 7/8/9/10/11, Acquia, Pantheon)
2. Backend (PHP 8.2+, Symfony, Composer, Drush)
3. Frontend (USWDS, Twig, Sass, WCAG 2.2, JavaScript)
4. Infrastructure (AWS, Docker, DDEV, CI/CD)
5. Database & Search (MySQL, Apache Solr, Redis, Elasticsearch)
6. AI Integration (mention as supplementary strength)

## Bullet Tag Priority
Primary: `drupal`, `cms`, `federal`
Secondary: `backend`, `fullstack`
Tertiary: `ai` (include 1-2 AI bullets to show modern skills)

## Notes
- This is Sam's strongest track — 12 years deep
- Security clearance is the competitive moat
- Target: ClearanceJobs, USAJOBS, federal contractors
- Always include the Oracle-to-Drupal migration story (Walgreens)
EOF

cat > agent-sam/templates/ai-dev.md << 'EOF'
# AI Applications Developer — Variant Template

## Professional Title
AI Solutions Engineer | Full-Stack Developer with AI Integration Expertise

## Summary Variant
Lead with: Senior dev bringing AI into production workflows, CrewAI/LangChain/Claude API, practical automation focus, 12+ years shipping software, learning-by-building narrative

## Skill Category Order
1. AI/ML (CrewAI, LangChain, Claude API, MCP Servers, Prompt Engineering, Python)
2. Backend (Python, PHP, Node.js, REST APIs)
3. Frontend (React, JavaScript, TypeScript, Data Visualization)
4. Infrastructure (AWS, Docker, CI/CD, Serverless)
5. CMS & Web (Drupal, Full-Stack — mention as foundation, not focus)

## Bullet Tag Priority
Primary: `ai`, `automation`, `python`
Secondary: `fullstack`, `api`
Tertiary: `drupal` (include 1-2 to show depth, not as focus)

## Notes
- Positioning: senior dev who automates, NOT ML researcher
- Emphasize practical AI: agents, automation, integration into workflows
- Courses + projects show commitment and trajectory
- MasterNode's AI tooling work is relevant here
- "Fastest way to learn AI is on the job" — show enthusiasm + foundation
EOF

cat > agent-sam/templates/fullstack.md << 'EOF'
# General Full-Stack Developer — Variant Template

## Professional Title
Senior Full-Stack Developer | Solutions Architect

## Summary Variant
Lead with: 12+ years full-stack, CMS/enterprise/startup range, cloud infrastructure, security clearance, AI-augmented development practices

## Skill Category Order
1. Languages (PHP, Python, JavaScript, TypeScript, SQL, HTML5, CSS3)
2. Frameworks (Symfony, Node.js, Angular, React — white-label Drupal as "CMS")
3. Infrastructure (AWS, Docker, CI/CD, Networking, Serverless)
4. Database & Search (MySQL, NoSQL, Elasticsearch, Redis, MongoDB)
5. Frontend (Responsive, WCAG, Component-based, Sass, Bootstrap)
6. AI & Automation (Copilot, Claude API, Python ML frameworks)

## Notes
- This is the Drupal resume with technology names white-labeled
- "Drupal" → "CMS" or "Enterprise CMS" where possible
- "Drush" → "CLI tooling" etc.
- Keep specific technical details but generalize the brand names
- Same bullets, different emphasis — broadens the funnel
EOF

# Create empty resume.json placeholder
cat > agent-sam/data/resume.json << 'EOF'
{
  "_comment": "Agent Sam — Career Knowledge Base. See docs/HANDOFF.md for schema documentation.",
  "_version": "0.3",
  "_lastUpdated": "2026-02-28",
  "_stage": "Stage 1 — populated from current resume. Stage 2 & 3 pending.",
  "meta": {},
  "summaries": {},
  "skills": [],
  "roles": [],
  "education": [],
  "certifications": [],
  "training": [],
  "projects": []
}
EOF

echo ""
echo "✅ Agent Sam directory created!"
echo ""
echo "Next steps:"
echo "  1. cd agent-sam"
echo "  2. Copy HANDOFF.md into docs/"
echo "  3. git init && git add -A && git commit -m 'Initial scaffold — Agent Sam v0.3'"
echo "  4. Create repo on GitHub and push"
echo "  5. Create Anthropic Project 'Agent Sam' with: resume.json, SYSTEM.md, HANDOFF.md, templates/*"
echo ""
