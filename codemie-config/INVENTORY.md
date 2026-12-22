# CodeMie Configuration Inventory

**Export Date:** 2026-12-22  
**Export Source:** https://codemie.lab.epam.com/  
**Project:** shahemeena_mariyam@epam.com  
**Repository:** https://github.com/Mariyam1997/codemie-sdlc-workflow

---

## 📊 Complete Inventory

### Assistants (9)

| # | Name | ID | Model | Toolkits | Datasource |
|---|------|-----|-------|----------|------------|
| 1 | Requirements Analyst (SDLC) | a80b983a-d8de-483c-bf5e-7b4d8f94f481 | claude-sonnet-5-5 | None | None |
| 2 | Software Architect (SDLC) | d3f70ec9-f5fc-4434-875a-a99fa97f83f7 | claude-sonnet-5-5 | None | codemie-sdlc-workflow |
| 3 | Design Reviewer (SDLC) | 241c209d-f61a-43a3-b52c-6f0791d17535 | claude-sonnet-5-5 | None | None |
| 4 | Implementation Planner (SDLC) | d0466c4a-0bcd-4525-8dee-340566a60745 | claude-sonnet-5-5 | None | codemie-sdlc-workflow |
| 5 | Developer (SDLC) | b7a1b69e-b125-48c2-a435-101039695268 | claude-sonnet-5-5 | None | codemie-sdlc-workflow |
| 6 | Code Reviewer (SDLC) | e3ab4c3c-d5ad-43ea-9f85-5b01a8e1f6af | claude-sonnet-5-5 | None | codemie-sdlc-workflow |
| 7 | QA Engineer (SDLC) | e8f35045-626a-4dca-b07d-44fec0e41092 | claude-sonnet-5-5 | None | codemie-sdlc-workflow |
| 8 | Release Manager (SDLC) | 2135bb49-7742-4065-9a1c-4e96389bb5ce | claude-sonnet-5-5 | VCS | codemie-sdlc-workflow |
| 9 | SDLC Orchestrator | b62830ad-420c-44df-b2b4-f8e38238f486 | claude-sonnet-5-5 | None | None |

### Workflows (1)

| Name | ID | Mode | Stages | Status |
|------|-----|------|--------|--------|
| Agentic SDLC Workflow | 7dc88209-6ba2-4a2b-bf83-ffd28d7e821e | Sequential | 8 | Active |

**Workflow Stages:**
1. Requirements Analysis → requirements-analyst
2. Architecture Design → software-architect
3. Design Review → design-reviewer
4. Implementation Planning → implementation-planner
5. Implementation → developer
6. Code Review → code-reviewer
7. Verification → qa-engineer
8. PR Preparation → release-manager

### Datasources (1)

| Name | ID | Type | Repository | Status |
|------|-----|------|------------|--------|
| codemie-sdlc-workflow | 79f1807d-70e8-4aa2-a9b6-bd680ce08f4d | code | https://github.com/Mariyam1997/codemie-sdlc-workflow | Completed |

**Datasource Details:**
- Branch: main
- Index Type: code
- Files Indexed: 82
- Embeddings Model: codemie-text-embedding-ada-002
- Documentation Generation: Enabled
- Shared: Yes

### Integrations (1)

| Name | ID | Type | Provider | Status |
|------|-----|------|----------|--------|
| git-2026-12-22_21-27 | 277c8eea-330f-4017-958d-03ae5d443528 | Git | GitHub | Active |

**Integration Details:**
- URL: https://github.com
- Auth Type: PAT (Personal Access Token)
- Project: shahemeena_mariyam@epam.com
- Setting Type: User

---

## 📁 Exported Files

### Assistants
- `assistants/requirements-analyst.json` (a80b983a...)
- `assistants/software-architect.json` (d3f70ec9...)
- `assistants/design-reviewer.json` (241c209d...)
- `assistants/implementation-planner.json` (d0466c4a...)
- `assistants/developer.json` (b7a1b69e...)
- `assistants/code-reviewer.json` (e3ab4c3c...)
- `assistants/qa-engineer.json` (e8f35045...)
- `assistants/release-manager.json` (2135bb49...)
- `assistants/sdlc-orchestrator.json` (b62830ad...)

### Workflows
- `workflows/agentic-sdlc-workflow.json` (7dc88209...)

### Datasources
- `datasources/codemie-sdlc-workflow.json` (79f1807d...)
- `datasources/github-integration.json` (277c8eea...)

### Automation Scripts
- `scripts/create-assistants.sh` - Creates all 9 assistants
- `scripts/create-workflow.sh` - Creates the workflow
- `scripts/setup-all.sh` - Complete automated setup

---

## 🔗 Dependencies

### Assistant → Datasource Links
- Software Architect → codemie-sdlc-workflow
- Implementation Planner → codemie-sdlc-workflow
- Developer → codemie-sdlc-workflow
- Code Reviewer → codemie-sdlc-workflow
- QA Engineer → codemie-sdlc-workflow
- Release Manager → codemie-sdlc-workflow

### Assistant → Toolkit Links
- Release Manager → VCS toolkit

### Workflow → Assistant Links
All 8 workflow stages reference specific assistants by ID in the YAML configuration.

---

## 📊 Statistics

| Metric | Count |
|--------|-------|
| Total Assistants | 9 |
| Total Workflows | 1 |
| Total Datasources | 1 |
| Total Integrations | 1 |
| Workflow Stages | 8 |
| Files Indexed | 82 |
| Total Configuration Files | 13 |
| Automation Scripts | 3 |

---

## ⚠️ Important Notes

### On Recreation

When recreating this setup in a new CodeMie project:
- **IDs will change** - All assistant, workflow, and datasource IDs will be different
- **Update references** - Workflow YAML must be updated with new assistant IDs
- **Reconfigure integration** - GitHub PAT must be provided again (not stored in export)
- **Adjust project names** - Replace `shahemeena_mariyam@epam.com` with your project

### Version Control

This export represents a **snapshot** at the export date. For the latest:
- Check CodeMie UI for any manual changes
- Re-export configurations periodically
- Keep this directory in sync with platform changes

---

**Last Updated:** 2026-12-22
