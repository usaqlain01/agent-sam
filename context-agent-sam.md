# AGENT SAM — Mission Handoff Document
## Resume Pipeline & Progressive Automation System
### Version 0.3 — "Two Master Agents"
**Last Updated:** 2026-02-28
**Authors:** Sam (Usman Saqlain) & OPPI (Claude Opus 4.6)
**Repository:** https://github.com/usaqlain01/agent-sam.git
---

## 1. MISSION STATEMENT

Agent Sam is an AI-assisted resume tailoring and job application pipeline. Its purpose is to enable Sam — a senior full-stack developer with 12+ years of experience, active US security clearance, and growing AI expertise — to efficiently apply for well-qualified positions across three career tracks while building toward a fully automated agentic workflow.

The system transforms a comprehensive career knowledge base (`resume.json`) into targeted, ATS-optimized resumes tailored to specific job descriptions. It is designed to scale from a manual two-agent workflow (Sam + Claude) into a fully automated CrewAI pipeline — but it ships today with humans filling in for agents.

**Core Principle:** We apply for positions Sam IS qualified for using FACTUAL career data. This system SELECTS relevant bullets from a knowledge base — it does NOT fabricate, inflate, or generate fictional experience. This is the fundamental architectural constraint that distinguishes Agent Sam from the flood of AI-generated fake applications polluting the job market.

---

## 2. PHILOSOPHY & KEY DECISIONS

### 2.1 Selection, Not Fabrication

The resume tailoring industry has a reputation problem. Most AI tools rewrite bullets to sound more relevant — inventing metrics, inflating scope, using generic corporate language. This triggers AI detection, fails interviews ("tell me about that migration you mentioned"), and contributes to a broken hiring ecosystem.

**Agent Sam's approach:** The knowledge base contains ONLY things Sam actually did. The AI's job is to SELECT the most relevant subset and ARRANGE them to match a JD's language and priorities. The AI may reorder skills, swap exact synonyms to match JD terminology ("CMS" ↔ "Drupal"), and choose which summary variant to use — but it never invents new bullets.

**Why this matters strategically:** In a market where 33.5% of hiring managers spot AI resumes in under 20 seconds and 19.6% reject them outright, factual specificity IS the anti-detection strategy. Bullets like "Wrote connector module for USA Jobs Portal API using Drupal's Plugin system" are unfakeable — they're too specific, too technical, and too contextual to be AI-generated.

### 2.2 Progressive Automation (v0.3 → v1.0)

Instead of building a complex agentic system before applying for jobs, we start with two human "Master Agents" (Sam and Claude) performing the work manually in the exact shape the automated system will eventually take. Then we replace one human task at a time with an actual agent.

**Why:** Time-to-first-application is the critical metric. Every day spent building infrastructure before applying is a day of lost opportunity in a competitive market. The manual process also generates specifications — by doing the work ourselves, we learn exactly what each agent needs to do well and where it'll fail.

| Version | State | Who Does What |
|---------|-------|---------------|
| **v0.3** | Current | Sam finds jobs, Claude tailors resumes, Sam applies, Claude tracks |
| **v0.4** | Near-term | Add JD Analyzer agent (auto-extract requirements from job postings) |
| **v0.5** | Next | Add Resume Matcher agent (auto-select bullets by keyword overlap) |
| **v0.6** | Next | Add Doc Generator agent (auto-produce .docx from template) |
| **v0.7** | Later | Add Job Scout agent (daily job discovery cron) |
| **v0.8** | Later | Add Application Tracker agent (auto-log and remind) |
| **v1.0** | End state | Pipeline Orchestrator ties all agents together; Sam only approves |

**Critical invariant:** The data structures (resume.json schema, JD analysis format, .docx template) remain IDENTICAL across all versions. v0.3 data feeds v1.0 agents without migration.

### 2.3 Three Career Tracks Only

Sam applies for positions in exactly three categories:

1. **Drupal CMS Developer** — Strongest position. 12 years deep. Active security clearance creates a moat for federal roles. This is the highest-probability track.

2. **AI Applications Developer** — Emerging position. Actively learning. Not claiming ML researcher — positioning as a senior dev integrating AI into practical workflows. Fastest way to level up is learning on the job.

3. **General Full-Stack Developer** — Sam's Drupal resume with technology names white-labeled. "Drupal" becomes "CMS," specific framework references become generic equivalents. Broadens the funnel without misrepresenting capability.

Each track has its own variant template defining which skills to lead with, which summary to use, and which bullet tags to prioritize.

### 2.4 Anti-AI-Detection Strategy

Research findings (2025-2026 hiring market):
- 66% of candidates now use AI for applications
- 75% of resumes rejected by ATS before human review
- AI detection looks for: low perplexity (predictable words), low burstiness (uniform sentences), generic buzzwords, keyword stuffing

**Our countermeasures are architectural, not post-processing:**
- Bullets are written by Sam (human voice, specific details, natural imperfection)
- AI selects, doesn't rewrite — so the prose is inherently human
- Sam does a final "human pass" on every resume before submission (required step)
- Varied sentence lengths in templates (mix 5-word punches with 30-word descriptions)
- Direct verbs ("Built," "Wrote," "Cut") instead of corporate-speak ("Leveraged," "Spearheaded")
- Specific technical details that are unfakeable (tools, APIs, team sizes, constraints)

### 2.5 Cover Letter Caution

Cover letters carry the HIGHEST AI-detection risk because they're free-form prose. Claude drafts them, but Sam must do a heavier rewrite pass than on resumes. Add personal details, reference something specific about the company, break a grammar rule intentionally. The cover letter is where the human voice matters most.

---

## 3. ARCHITECTURE

### 3.1 System Components

```
INPUT:  Job Description (pasted text or URL)
         ↓
PROCESS: JD Analysis → Knowledge Base Match → Bullet Selection → Assembly → Human Review
         ↓
OUTPUT: Tailored resume.docx + cover_letter.pdf + tracking.md entry
```

### 3.2 The Knowledge Base (resume.json)

The heart of the system. A structured JSON file containing Sam's complete career data, tagged for machine parsing.

**Key design decisions:**
- **JSON format** (not YAML, not markdown) — machine-parseable for future agents, unambiguous syntax, native to Python/CrewAI. Use JSONC (JSON with Comments) for human editing comfort in VS Code.
- **Tags on every bullet** — each bullet is tagged with variant codes (`drupal`, `ai`, `fullstack`) so the system can filter by track.
- **Keywords on every bullet** — ATS-matchable terms extracted from each bullet, enabling keyword-overlap scoring against JD requirements.
- **Impact field** — quantifiable results when available ("saved millions," "reduced latency by 40%"), enabling the system to prioritize high-impact bullets.
- **Built in 3 stages:** Stage 1 (current resume → JSON), Stage 2 (new data: Genesys Works, AI skills, courses), Stage 3 (historic resumes expanding older role bullets 3x).

### 3.3 Variant Templates

Three markdown files, one per career track. Each defines:
- Which professional summary to use
- Skill category ordering (e.g., Drupal variant leads with CMS skills; AI variant leads with AI/ML)
- Bullet tag priority (which tags to select first)
- Professional title for the header
- Any track-specific formatting notes

### 3.4 Directory Structure (GitHub Repo)

```
agent-sam/
├── data/
│   └── resume.json              # The knowledge base (heart of everything)
├── templates/
│   ├── drupal.md                # Drupal variant assembly instructions
│   ├── ai-dev.md                # AI Dev variant assembly instructions
│   └── fullstack.md             # Full Stack variant assembly instructions
├── docs/
│   ├── HANDOFF.md               # This document (mission context)
│   ├── SYSTEM.md                # Operating instructions for OPPI / future agents
│   └── RESEARCH.md              # Key findings on ATS, AI detection, market
├── output/                      # Generated resumes (.gitignored)
│   └── .gitkeep
├── agents/                      # Future CrewAI agents (empty in v0.3)
│   ├── config/
│   │   ├── agents.yaml          # Agent role definitions (v0.5+)
│   │   └── tasks.yaml           # Task definitions (v0.5+)
│   ├── tools/
│   │   ├── jd_parser.py         # JD extraction tool (v0.4+)
│   │   ├── keyword_matcher.py   # Resume-JD matching (v0.5+)
│   │   └── doc_generator.py     # DOCX generation (v0.6+)
│   ├── crew.py                  # CrewAI crew definition (v0.5+)
│   └── main.py                  # Entry point (v0.5+)
├── tracking.md                  # Application log
├── README.md                    # Project overview + setup
├── .gitignore                   # Excludes output/, .env, node_modules/
└── pyproject.toml               # Python deps when agents are built (v0.5+)
```

### 3.5 Anthropic Project Files (Subset)

The Claude Project "Agent Sam" contains a curated subset:
```
Project Files:
├── resume.json          # Synced from repo — the knowledge base
├── SYSTEM.md            # Claude's operating instructions
├── drupal.md            # Drupal variant template
├── ai-dev.md            # AI Dev variant template
├── fullstack.md         # Full Stack variant template
└── HANDOFF.md           # This document
```

These are the files Claude needs in every conversation. They load automatically as project context.

---

## 4. OPERATING PROTOCOL (v0.3)

### 4.1 Master Agent Duties

**Master Agent Sam:**
- Uses general intelligence, job boards (ClearanceJobs, USAJOBS, LinkedIn, Dice, Indeed), networking, and referrals to find suitable positions
- Shortlists job descriptions that match one of the three career tracks
- Pastes JD into a Agent Sam conversation with track indicator ("Drupal role" / "AI role" / "Full stack role")
- Reviews Claude's output, applies human voice edits
- Submits applications (fills forms, uploads documents, hits apply)
- Reports back: "Applied — [Company] — [Role] — [Date]"

**Master Agent OPPI (Claude Opus):**
- Reads the pasted JD and analyzes requirements (skills, qualifications, keywords, company context)
- Reads the appropriate variant template for the indicated track
- Reads resume.json and selects matching bullets by tag + keyword overlap
- Assembles a tailored .docx resume and cover letter draft
- Hands files to Sam with a brief note on emphasis and keyword matches
- Updates tracking.md after Sam confirms application submission

### 4.2 Conversation Threading Strategy

**Recommended pattern:** One conversation per application session, batching 2-4 similar roles.

- **"Drupal Batch — Mar 1"** — Drop 2-3 Drupal JDs, get all tailored in one session
- **"AI Dev — Company X Deep Dive"** — One complex role gets its own conversation
- **"Data Update"** — Dedicated conversations for adding new data to resume.json
- **Avoid:** One mega-thread with 30+ applications (context degrades after 20+ exchanges)

### 4.3 Quality Gates

Every resume goes through these checks before submission:
1. **ATS Check:** Standard section headers, no tables/graphics, clean formatting
2. **Keyword Check:** Top 5-8 JD requirements appear in resume (exact terms, not synonyms)
3. **Human Voice Check:** Sam reads it aloud — does it sound like him or like a robot?
4. **Factual Check:** Every bullet traces back to something Sam actually did
5. **Cover Letter Voice Check:** At least one personal/specific detail added by Sam

---

## 5. CONTEXT: SAM'S PROFILE

### 5.1 Career Summary

- **12+ years** full-stack development, heavy PHP/Drupal specialization
- **Active US Security Clearance** — competitive moat for federal roles
- **AWS Certified** — Solutions Architect Associate + Developer Associate
- **Acquia Certified** — Drupal 8 Foundations
- **B.Sc Computer Science** — Northeastern University (2011)
- **Co-founder, MasterNode Inc.** — Web3/blockchain SaaS (2022-2024)

### 5.2 Current Position

**Concept Plus LLC** (Federal Contractor: HHS USA) — Senior Drupal Developer — Dec 2024 – Present
- Building/maintaining web applications for Health & Human Services
- AWS cloud deployment, USWDS frontend, Apache Solr search, Redis caching
- Custom modules, API integrations (USA Jobs Portal), SSO login
- Note: Contract ~60% complete, new developer being brought in to accelerate

### 5.3 Previous Roles (Summary)

- **Genesys Works** — [ROLE TBD, Nov 2025 - Present] — DATA NEEDED FROM SAM
- **MasterNode Inc.** — Co-Founder & Tech Architect (Mar 2022 - May 2024)
- **HNI Corporation** — Senior Drupal Developer (Aug 2019 - Mar 2022)
- **Walgreens / Photon I.T.** — Software Engineer (Sep 2018 - Aug 2019)
- **BuiltIn Inc.** — Developer (Jan 2018 - Jul 2018)
- **Caxy Interactive** — Web Developer (Apr 2015 - Jun 2017)

### 5.4 AI Skills & Training (Partial — DATA NEEDED)

**Known courses (from memory):**
- DeepLearning.AI: Claude Code Agentic Coding
- DeepLearning.AI: Multi AI Agent Systems with CrewAI
- DeepLearning.AI: Build Apps with LangChain
- DeepLearning.AI: Build AI Apps with MCP Servers

**Known tools:** GitHub Copilot, Claude API, ChatGPT, Gemini, Google Colab, Python Notebook

**Status:** Sam to provide complete list of completed vs. in-progress courses, any additional AI tools/frameworks used, and any AI integration work done in paid roles.

### 5.5 Online Presence

- **LinkedIn:** https://www.linkedin.com/in/usaqlain/ (needs update — missing recent positions)
- **GitHub:** https://github.com/usaqlain01 (429 contributions/year, active on Genesys Works repos)
- **Portfolio:** https://visualcv-ashen.vercel.app (becoming usmanport.com)
- **MasterNode:** https://masternode-ten.vercel.app/ (demo)

### 5.6 Competitive Advantages

1. **Security clearance** — Dramatically narrows the candidate pool for federal roles
2. **Oracle-to-Drupal migration story** — Saved Walgreens millions, zero performance loss (great interview talking point)
3. **Federal web expertise** — USWDS, Section 508, FedRAMP, AMS SSO — niche and high-demand
4. **Startup-to-enterprise range** — Co-founded MasterNode, served Fortune 500 (Walgreens, HNI), federal government (HHS)
5. **AI learning-by-building narrative** — Not claiming ML researcher; positioning as senior dev who automates real-world workflows with AI

---

## 6. DATA GAPS (Must Be Filled Before Production Use)

### Priority 1 — Genesys Works
- Full title and role description
- Start date (believed Nov 2025), end date or "Present"
- 8-15 specific bullets: what was built, what technologies, what impact
- How this role relates to the three career tracks

### Priority 2 — AI Skills & Courses
- Complete list of completed AI/ML courses with dates
- Complete list of in-progress courses
- AI tools actively used in paid work (not just personal learning)
- Any AI features/integrations built in paid roles (at Concept Plus, Genesys Works)
- Personal AI projects (OPPI dashboard, agent pipeline work)

### Priority 3 — Historic Resume Bullets
- Expanded bullets from Google Drive resume versions for all previous roles
- Especially: non-Drupal variants (Cloud Architect, Frontend Dev, Laravel Dev, Tech Architect)
- These will 3x the selection depth per role in resume.json

---

## 7. KEY RESEARCH REFERENCES

### Open Source Resume Tailoring Systems
- **GARY** (github.com/praneethravuri/gary) — CrewAI-based, resume.json input, 3-agent crew, Google Sheets tracking. Closest to our target architecture.
- **resume-tailoring-agent** (github.com/ramansrivastava) — CrewAI with PDF parser, keyword matcher, JD parser tools
- **resume-optimization-crew** (github.com/tonykipkemboi) — CrewAI multi-agent with match scoring
- **ResumeFlow** (arxiv.org/html/2402.06221v1) — Academic paper formalizing the Extract→Match→Generate pipeline
- **LLM Resume Optimizer** (Medium/leofgonzalez) — Streamlit + PostgreSQL + Jinja2 template approach

### ATS & AI Detection Research
- 97% of large companies use ATS (LinkedIn Global Talent Trends 2024)
- 78% of large tech firms use AI models to pre-filter resumes (LinkedIn Talent Report 2025)
- 66% of candidates use AI for applications (Career Group Companies 2025)
- 33.5% of hiring managers spot AI in <20 seconds (TopResume 2025)
- 19.6% reject AI-generated resumes outright (TopResume 2025)
- AI detection signals: low perplexity, low burstiness, generic buzzwords, uniform structure

### Commercial Tools Evaluated
- Teal ($29/mo) — Best toggle on/off approach for manual tailoring
- Jobscan ($49/mo) — Best keyword gap analysis
- Rezi AI — Comprehensive builder but slow for volume
- Seekario — Full job search management
- SkillSyncer — Strong ATS analysis, weak on automation

---

## 8. NAMING CONVENTIONS

- **Agent Sam** — The overall system (code name for our resume pipeline, named after the human principal)
- **OPPI** — Opportunity Pipeline & Proactive Intelligence (the broader career strategy; Sam's name for Claude in this context)
- **Gary** — Reference architecture we're inspired by (the open-source CrewAI project)
- **v0.3** — Current version: two Master Agents (Sam + Claude), no actual automation
- **resume.json** — The knowledge base file (always lowercase, always this exact filename)
- **tracking.md** — The application log (always lowercase)

---

## 9. ANTI-PATTERNS TO AVOID

1. **DO NOT build the full CrewAI pipeline before applying for jobs.** Start applying with v0.3 (manual process). Build agents in parallel.
2. **DO NOT fabricate resume bullets.** Select from factual data only. Ever.
3. **DO NOT over-polish prose.** Imperfect human voice beats polished AI voice in 2026 hiring.
4. **DO NOT apply for positions Sam isn't qualified for.** Three tracks only. All well-qualified.
5. **DO NOT spend more than 20 minutes per application** in v0.3. If it takes longer, the knowledge base or templates need improvement.
6. **DO NOT skip the human review pass.** It's a feature, not a bottleneck.
7. **DO NOT put resume.json on a public GitHub repo without sanitizing.** Use .gitignore or make the repo private. Personal career data should not be public.

---

## 10. HOW TO USE THIS DOCUMENT

### Starting a Fresh Conversation
Upload this file as part of the "Agent Sam" Anthropic Project. When starting any new conversation in that project, OPPI will have full context of the mission, architecture, and philosophy without needing re-explanation.

### Updating This Document
When significant decisions are made (new career track added, architecture change, version bump), update this document in the project files and push to the GitHub repo.

### If Context Is Lost
If this document somehow isn't in the project context, Sam can paste it into a new conversation with the instruction: "Read this handoff document. This is our active project. Proceed as OPPI." Claude will have ~90% of the context needed to continue effectively.

---

## 11. IMMEDIATE NEXT STEPS

1. **Sam creates the GitHub repo** `agent-sam` with the directory structure from Section 3.4
2. **Sam creates the Anthropic Project** "Agent Sam" with HANDOFF.md and SYSTEM.md as project files
3. **OPPI builds resume.json schema** (Stage 1: populated from current resume)
4. **Sam provides Genesys Works data** (Stage 2: brain dump, any format)
5. **Sam provides historic resumes** from Google Drive (Stage 3: expanded bullets)
6. **OPPI drafts SYSTEM.md** (Claude's operating instructions for the project)
7. **OPPI drafts variant templates** (drupal.md, ai-dev.md, fullstack.md)
8. **First real JD gets dropped in** → first tailored resume generated → first application submitted

**Target: First application submitted within 48 hours of completing Steps 3-4.**

---

*Agent Sam v0.3 — "Two Master Agents"*
*Built for Usman Saqlain — February 2026*
*"Selection, not fabrication. Ship today, automate tomorrow."*
