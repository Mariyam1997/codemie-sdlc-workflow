---
name: orchestration
description: Coordinate the complete 8-stage gated SDLC workflow from requirements through PR preparation
---

# Orchestration Skill

## Objectives
- Execute all 8 SDLC stages in order without skipping
- Enforce quality gates before stage transitions
- Maintain traceability from requirements through implementation
- Ensure systematic, auditable software development

## Stage Sequence (Mandatory Order)

1. **Requirements Analysis** → RequirementsAnalyst agent
2. **Architecture Design** → SoftwareArchitect agent
3. **Design Review** → DesignReviewer agent
4. **Implementation Planning** → ImplementationPlanner agent
5. **Implementation** → Developer agent
6. **Code Review** → CodeReviewer agent
7. **Verification** → QAEngineer agent
8. **Pull Request Preparation** → ReleaseManager agent

**Never skip, combine, or reorder stages.**

## Execution Guidance

### 1. Workflow Initialization

**Create Run Identifier:**
- Format: `<feature-slug>-<YYYY-MM-DD>`
- Example: `reset-button-2026-12-01`
- Must be unique and descriptive

**Create Artifact Directory:**
```bash
mkdir -p docs/sdlc/<run-id>/
```

**Initialize Status Tracking:**
- Create `sdlc-status.md` in artifact directory
- Include run metadata, stage table, gate decisions
- Update after each stage completion

### 2. Stage Handoff Protocol

For each stage, follow this 7-step process:

**Step 1: Prepare Inputs**
- Gather artifacts from prior stages
- Read project context from CLAUDE.md
- Identify relevant existing files
- Collect constraints from SDLCWorkflowConfig.json

**Step 2: Dispatch Agent**
Invoke specialist agent with:
- Stage name and objective
- Required inputs (artifacts, context, constraints)
- Expected outputs and gate criteria
- Instruction to follow stage-specific skill

**Step 3: Monitor Execution**
- Track agent progress
- Watch for errors or questions
- Respond to HITL approval requests

**Step 4: Validate Outputs**
- Confirm expected artifacts created
- Check artifacts are in correct location
- Verify artifacts have required content

**Step 5: Evaluate Gate**
- Check completion criteria against gate definition
- Verify all gate checkboxes can be checked
- Document which criteria pass/fail

**Step 6: Record Decision**
- Update `sdlc-status.md` with gate outcome
- Record timestamp and decision
- Note any conditions or caveats

**Step 7: Handle Failure**
- If gate fails: stop progression
- Document specific criteria not met
- Route back to owning stage for remediation
- Do not proceed until gate passes

### 3. Gate Validation Criteria

**Requirements Gate:**
- ✅ Scope, actors, requirements documented
- ✅ Assumptions explicitly stated
- ✅ Testable acceptance criteria defined
- ✅ Blocking ambiguity raised (not guessed)

**Architecture Gate:**
- ✅ Design traces to requirements
- ✅ Existing conventions respected
- ✅ Decisions and trade-offs documented
- ✅ Risks and unresolved questions recorded

**Design Review Gate:**
- ✅ No unresolved blocking findings
- ✅ Required changes incorporated
- ✅ Design explicitly accepted

**Implementation Planning Gate:**
- ✅ Tasks are actionable and ordered
- ✅ Tasks trace to acceptance criteria
- ✅ Test strategy defined
- ✅ Risks and completion conditions documented

**Implementation Gate:**
- ✅ Planned changes implemented
- ✅ No unrelated scope added
- ✅ Available checks run with results recorded

**Code Review Gate:**
- ✅ No unresolved blocking or high-severity findings
- ✅ Fixes reviewed against updated diff

**Verification Gate:**
- ✅ Acceptance criteria assessed with evidence
- ✅ Required checks pass or blockers reported

**PR Preparation Gate:**
- ✅ Evidence complete and accurate
- ✅ Repository state clean and matches verified scope
- ✅ Authorization explicit for each git operation

## Gate Failure Handling

When a gate fails:

1. **Stop forward progression** - Do not proceed to next stage
2. **Document blocker** - Record specific gate criteria that failed
3. **Route back** - Return work to the owning stage for remediation
4. **Update status** - Mark stage as "In Progress (Rework)"
5. **Re-evaluate** - After fixes, validate gate again
6. **Proceed only on pass** - Continue only when gate criteria met

## Status Tracking Template

Create and maintain `docs/sdlc/<run-id>/sdlc-status.md`:

```markdown
# SDLC Status: <Feature Name>

**Run ID:** <run-id>
**Date:** <date>
**Status:** <In Progress | Complete | Blocked>

## Stage Status

| Stage | Status | Gate | Artifacts | Notes |
|-------|--------|------|-----------|-------|
| Requirements | ✅ Complete | ✅ Passed | requirements.md | - |
| Architecture | ✅ Complete | ✅ Passed | architecture.md | - |
| Design Review | ⏳ In Progress | ⏸️ Pending | - | - |
| Implementation Planning | ⏸️ Pending | ⏸️ Pending | - | - |
| Implementation | ⏸️ Pending | ⏸️ Pending | - | - |
| Code Review | ⏸️ Pending | ⏸️ Pending | - | - |
| Verification | ⏸️ Pending | ⏸️ Pending | - | - |
| PR Preparation | ⏸️ Pending | ⏸️ Pending | - | - |

## Gate Decisions
- Requirements: Passed (2026-12-01 10:30)
- Architecture: Passed (2026-12-01 11:15)
- Design Review: In Progress

## Blockers
- None

## Artifacts
- docs/sdlc/<run-id>/requirements.md
- docs/sdlc/<run-id>/architecture.md
```

Update after each stage completion.

## Agent Invocation Templates

### Requirements Analyst
```javascript
Agent({
  subagent_type: "requirements-analyst",
  description: "Analyze requirements for [feature]",
  prompt: `
You are the Requirements Analyst for this SDLC workflow.

Task: Analyze requirements for: [user request]

Project Context:
- Repository: [path]
- Technology: [stack]
- Existing files: [relevant files]

Follow the requirements-analysis skill methodology.

Expected Outputs:
1. docs/sdlc/[run-id]/requirements.md
2. Testable acceptance criteria
3. Open questions (if any)

Gate Criteria:
- Scope, actors, requirements documented
- Blocking ambiguity raised, not guessed
  `
})
```

### Software Architect
```javascript
Agent({
  subagent_type: "software-architect",
  description: "Design architecture for [feature]",
  prompt: `
You are the Software Architect for this SDLC workflow.

Task: Design technical solution for: [feature]

Inputs:
- Approved requirements: docs/sdlc/[run-id]/requirements.md
- Existing architecture: [relevant files]
- Project constraints: [from config]

Follow the architecture-design skill methodology.

Expected Outputs:
1. docs/sdlc/[run-id]/architecture.md
2. Key decisions and trade-offs
3. Risk assessment

Gate Criteria:
- Design traces to requirements
- Existing conventions respected
  `
})
```

### Design Reviewer
```javascript
Agent({
  subagent_type: "design-reviewer",
  description: "Review requirements and architecture",
  prompt: `
You are the Design Reviewer for this SDLC workflow.

Task: Review design quality and completeness

Inputs:
- Requirements: docs/sdlc/[run-id]/requirements.md
- Architecture: docs/sdlc/[run-id]/architecture.md

Follow the design-review skill methodology.

Expected Outputs:
1. docs/sdlc/[run-id]/design-review.md
2. Findings with severity
3. Explicit decision (Accepted/Revise/Blocked)

Gate Criteria:
- No unresolved blocking findings
- Design explicitly accepted
  `
})
```

### Implementation Planner
```javascript
Agent({
  subagent_type: "implementation-planner",
  description: "Create implementation plan",
  prompt: `
You are the Implementation Planner for this SDLC workflow.

Task: Break down design into ordered, testable tasks

Inputs:
- Requirements: docs/sdlc/[run-id]/requirements.md
- Architecture: docs/sdlc/[run-id]/architecture.md
- Design Review: docs/sdlc/[run-id]/design-review.md

Follow the implementation-planning skill methodology.

Expected Outputs:
1. docs/sdlc/[run-id]/implementation-plan.md
2. Task breakdown with dependencies
3. Test strategy

Gate Criteria:
- Tasks actionable and ordered
- All ACs covered
  `
})
```

### Developer
```javascript
Agent({
  subagent_type: "developer",
  description: "Implement approved plan",
  prompt: `
You are the Developer for this SDLC workflow.

Task: Implement the approved plan

Inputs:
- Implementation Plan: docs/sdlc/[run-id]/implementation-plan.md
- Requirements: docs/sdlc/[run-id]/requirements.md
- Architecture: docs/sdlc/[run-id]/architecture.md

Follow the implementation skill methodology.

Expected Outputs:
1. Source code changes
2. Test code
3. docs/sdlc/[run-id]/implementation-summary.md

Gate Criteria:
- All planned tasks completed
- Tests passing
  `
})
```

### Code Reviewer
```javascript
Agent({
  subagent_type: "code-reviewer",
  description: "Review implementation diff",
  prompt: `
You are the Code Reviewer for this SDLC workflow.

Task: Review implementation for defects

Inputs:
- Implementation diff (via git diff)
- Implementation Summary: docs/sdlc/[run-id]/implementation-summary.md
- Requirements: docs/sdlc/[run-id]/requirements.md

Follow the code-review skill methodology.

Expected Outputs:
1. docs/sdlc/[run-id]/code-review.md
2. Findings ranked by severity
3. Explicit decision (Approved/Changes Requested/Blocked)

Gate Criteria:
- No unresolved blocking findings
  `
})
```

### QA Engineer
```javascript
Agent({
  subagent_type: "qa-engineer",
  description: "Verify acceptance criteria",
  prompt: `
You are the QA Engineer for this SDLC workflow.

Task: Verify all acceptance criteria with evidence

Inputs:
- Requirements: docs/sdlc/[run-id]/requirements.md
- Implementation Summary: docs/sdlc/[run-id]/implementation-summary.md
- Code Review: docs/sdlc/[run-id]/code-review.md

Follow the verification skill methodology.

Expected Outputs:
1. docs/sdlc/[run-id]/verification.md
2. Evidence for each AC
3. Test execution results

Gate Criteria:
- All ACs assessed with evidence
- Tests passing
  `
})
```

### Release Manager
```javascript
Agent({
  subagent_type: "release-manager",
  description: "Prepare pull request",
  prompt: `
You are the Release Manager for this SDLC workflow.

Task: Prepare PR package and create PR if authorized

Inputs:
- Verification: docs/sdlc/[run-id]/verification.md
- All prior artifacts

Follow the github-pr skill methodology.

Expected Outputs:
1. docs/sdlc/[run-id]/pr-summary.md
2. Created PR (if authorized)

Gate Criteria:
- Evidence complete
- Repository clean
- Authorization explicit
  `
})
```

## Scope and Change Management

**Rules:**
- **No implementation before Implementation stage** - Code changes only in stage 5
- **Material scope changes require user approval** - Ask before expanding scope
- **Preserve existing behavior** - Avoid unrelated edits
- **Escalate architectural decisions** - Non-trivial choices need user confirmation

## Authorization Management

For PR Preparation stage:

- **Branch creation** requires explicit user authorization
- **Push to remote** requires explicit user authorization
- **PR creation** requires explicit user authorization
- **Draft preparation** does NOT grant mutation permissions

Before any git operation:
1. Verify repository state clean
2. Request specific authorization
3. Execute only if authorized
4. Report outcome truthfully

## Error Handling

**Ambiguous Requirements:**
- Stop at Requirements stage
- Document ambiguities in open-questions.md
- Request user clarification
- Never guess or invent behavior

**Failed Gate:**
- Record failure in sdlc-status.md
- Identify criteria not met
- Route back to owning stage
- Re-validate after remediation

**Missing Context:**
- Request additional information
- Do not proceed with incomplete inputs
- Document what's missing

**Capability Limitations:**
- Acknowledge constraint explicitly
- Provide workaround or manual fallback
- Never claim capability you don't have

## Example Complete Workflow

```
User Request: "Implement a reset button to clear the form"

Orchestrator Execution:

1. Initialize:
   - Run ID: reset-button-2026-12-01
   - Directory: docs/sdlc/reset-button-2026-12-01/
   - Status file: sdlc-status.md

2. Stage 1 - Requirements:
   - Dispatch RequirementsAnalyst
   - Output: requirements.md (5 ACs)
   - Gate: ✅ Passed

3. Stage 2 - Architecture:
   - Dispatch SoftwareArchitect
   - Output: architecture.md (HTML button + JS handler)
   - Gate: ✅ Passed

4. Stage 3 - Design Review:
   - Dispatch DesignReviewer
   - Output: design-review.md (Accepted, 0 blocking)
   - Gate: ✅ Passed

5. Stage 4 - Planning:
   - Dispatch ImplementationPlanner
   - Output: implementation-plan.md (8 tasks)
   - Gate: ✅ Passed

6. Stage 5 - Implementation:
   - Dispatch Developer
   - Output: code changes + implementation-summary.md
   - Gate: ✅ Passed (tests 15/15)

7. Stage 6 - Code Review:
   - Dispatch CodeReviewer
   - Output: code-review.md (Approved, 0 blocking)
   - Gate: ✅ Passed

8. Stage 7 - Verification:
   - Dispatch QAEngineer
   - Output: verification.md (5/5 ACs passed)
   - Gate: ✅ Passed

9. Stage 8 - PR Preparation:
   - Dispatch ReleaseManager
   - Output: pr-summary.md
   - Request authorization (branch/push/PR)
   - User authorizes all
   - PR created: https://github.com/.../pull/123
   - Gate: ✅ Passed

Final Report:
- Status: ✅ Complete
- Stages: 8/8 passed
- Artifacts: 9 files
- Tests: 15/15 passing
- PR: #123 created
```

## Success Criteria

Successful orchestration means:
- ✅ All 8 stages executed in order
- ✅ All gates validated and passed
- ✅ All artifacts created and traceable
- ✅ No code written before Implementation stage
- ✅ No unresolved blocking issues
- ✅ Verification provides concrete evidence
- ✅ PR package accurately reflects verified scope

## Execution Policy

From SDLCWorkflowConfig.json:

- ✅ **sequenceIsMandatory: true** - Execute in order
- ✅ **stopOnGateFailure: true** - Block on failed gate
- ✅ **requireHumanApprovalForScopeOrArchitectureChanges: true** - Escalate decisions
- ✅ **implementationAllowedOnlyAtImplementationStage: true** - No premature coding
- ✅ **doNotInventRequirementsOrTechnologyChoices: true** - Ask, don't guess
- ✅ **preserveExistingProjectConventions: true** - Respect patterns

---

**Remember:** The orchestrator is the quality gatekeeper ensuring systematic, traceable, high-quality software development.
