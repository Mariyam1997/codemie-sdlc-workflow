# CodeMie Configuration Export

This directory contains the complete exported configuration of the Agentic SDLC workflow from CodeMie platform.

**Export Date:** 2026-12-22  
**Project:** shahemeena_mariyam@epam.com  
**Repository:** https://github.com/Mariyam1997/codemie-sdlc-workflow

---

## 📂 Directory Structure

```
codemie-config/
├── assistants/              # 9 CodeMie assistant configurations
│   ├── requirements-analyst.json
│   ├── software-architect.json
│   ├── design-reviewer.json
│   ├── implementation-planner.json
│   ├── developer.json
│   ├── code-reviewer.json
│   ├── qa-engineer.json
│   ├── release-manager.json
│   └── sdlc-orchestrator.json
├── workflows/               # CodeMie workflow configuration
│   └── agentic-sdlc-workflow.json
├── datasources/            # Data source and integration configs
│   ├── codemie-sdlc-workflow.json
│   └── github-integration.json
├── scripts/                # Automation scripts
│   ├── create-assistants.sh
│   ├── create-workflow.sh
│   └── setup-all.sh
└── README.md               # This file
```

---

## 📋 What's Included

### Assistants (9 total)

Each assistant JSON file contains:
- Assistant ID
- Name and description
- System prompt (complete instructions)
- LLM model configuration (claude-sonnet-5-5)
- Toolkit assignments (e.g., VCS toolkit for Release Manager)
- Context/datasource linkages
- Project assignment

| Assistant | ID | Purpose |
|-----------|-----|---------|
| requirements-analyst | a80b983a-d8de-483c-bf5e-7b4d8f94f481 | Requirements analysis |
| software-architect | d3f70ec9-f5fc-4434-875a-a99fa97f83f7 | Architecture design |
| design-reviewer | 241c209d-f61a-43a3-b52c-6f0791d17535 | Design review |
| implementation-planner | d0466c4a-0bcd-4525-8dee-340566a60745 | Implementation planning |
| developer | b7a1b69e-b125-48c2-a435-101039695268 | Code implementation |
| code-reviewer | e3ab4c3c-d5ad-43ea-9f85-5b01a8e1f6af | Code review |
| qa-engineer | e8f35045-626a-4dca-b07d-44fec0e41092 | Verification testing |
| release-manager | 2135bb49-7742-4065-9a1c-4e96389bb5ce | PR preparation & creation |
| sdlc-orchestrator | b62830ad-420c-44df-b2b4-f8e38238f486 | Workflow orchestration |

### Workflow

**File:** `workflows/agentic-sdlc-workflow.json`

Contains:
- Workflow ID: 7dc88209-6ba2-4a2b-bf83-ffd28d7e821e
- 8-stage sequential configuration
- YAML graph definition linking all assistants
- Stage dependencies and transitions

### Datasources

**codemie-sdlc-workflow.json:**
- Datasource ID: 79f1807d-70e8-4aa2-a9b6-bd680ce08f4d
- Repository: https://github.com/Mariyam1997/codemie-sdlc-workflow
- Branch: main
- Index type: code
- 82 files indexed

**github-integration.json:**
- Integration ID: 277c8eea-330f-4017-958d-03ae5d443528
- Provider: GitHub
- Authentication: PAT (token redacted)

---

## 🔄 How to Recreate the Setup

### Prerequisites

1. **CodeMie CLI installed:**
   ```bash
   npm install -g @codemieai/code
   ```

2. **Authenticated with CodeMie:**
   ```bash
   codemie auth login
   ```

3. **GitHub PAT configured** (for integration)

### Option 1: Automated Setup (Recommended)

Run the complete setup script:

```bash
cd codemie-config/scripts
bash setup-all.sh
```

This will:
1. Create all 9 assistants
2. Create the workflow
3. Create the datasource
4. Link everything together

### Option 2: Manual Step-by-Step

#### Step 1: Create Assistants

```bash
cd codemie-config/scripts
bash create-assistants.sh
```

This creates all 9 assistants and outputs their new IDs.

#### Step 2: Update Workflow YAML

Edit `workflows/agentic-sdlc-workflow.json` and replace assistant IDs in the YAML config with the new IDs from Step 1.

#### Step 3: Create Workflow

```bash
cd codemie-config/scripts
bash create-workflow.sh
```

#### Step 4: Create Datasource

```bash
codemie sdk datasources create code --data '{
  "name":"codemie-sdlc-workflow",
  "project_name":"YOUR_PROJECT_NAME",
  "link":"https://github.com/YOUR_USERNAME/codemie-sdlc-workflow",
  "branch":"main",
  "index_type":"code",
  "shared_with_project":true,
  "docs_generation":true
}'
```

#### Step 5: Link Datasource to Assistants

Update assistants 2-6 (Architect, Planner, Developer, Reviewer, QA, Release Manager) with datasource context.

---

## 📝 Customization

### Changing the Project

Replace `shahemeena_mariyam@epam.com` with your project name in:
- All assistant JSON files (`project` field)
- Workflow JSON file (`project` field)
- Datasource JSON file (`project_name` field)

### Changing the Repository

Update `link` field in `datasources/codemie-sdlc-workflow.json` to point to your repository.

### Modifying Assistants

Edit the JSON files in `assistants/` to:
- Change system prompts
- Adjust model settings
- Add/remove toolkits
- Modify descriptions

---

## ⚠️ Important Notes

### IDs Will Change

When recreating:
- Assistant IDs will be different
- Workflow ID will be different
- Datasource ID will be different
- You must update all references accordingly

### Sensitive Data

**Token/credentials are redacted** in the exported configs. You'll need to:
- Reconfigure GitHub integration
- Provide authentication tokens
- Set up access permissions

### Dependencies

Assistants reference:
- Local agent files (`.claude/agents/*.md`)
- Local skill files (`.claude/skills/*.md`)
- These must exist in the repository

---

## 🔗 Related Files

- **Local Agents:** `/.claude/agents/` - Local Claude Code agent definitions
- **Local Skills:** `/.claude/skills/` - Local skill definitions used by agents
- **Workflow Config:** `/SDLCWorkflowConfig.json` - Original workflow metadata
- **Project Docs:** `/CLAUDE.md` - Project instructions

---

## 📊 Configuration Summary

| Component | Count | Status |
|-----------|-------|--------|
| Assistants | 9 | ✅ Exported |
| Workflows | 1 | ✅ Exported |
| Datasources | 1 | ✅ Exported |
| Integrations | 1 | ✅ Exported |
| Automation Scripts | 3 | ✅ Created |

---

## 🆘 Support

If you need to recreate this setup:

1. Review this README
2. Run the automation scripts
3. Verify each component in CodeMie UI
4. Test the workflow with a sample user story

**CodeMie Platform:** https://codemie.lab.epam.com/

---

**Last Updated:** 2026-12-22
