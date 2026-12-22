---
name: requirements-analysis
description: Turn a request and project context into an agreed, testable requirements baseline
---

# Requirements Analysis Skill

## Objectives
- Establish scope, users, expected outcomes, and constraints
- Convert desired behavior into unambiguous, testable requirements
- Identify uncertainty early without turning assumptions into facts

## Execution Guidance

1. **Read the user request** and available product/repository context
   - Separate explicit requirements from inferred context and unknowns
   - Identify what's stated vs. what's assumed

2. **Define scope boundaries**
   - Goals: What we're trying to achieve
   - Actors: Who interacts with this feature
   - In-scope behavior: What's included
   - Out-of-scope behavior: What's NOT included
   - Dependencies: What this relies on
   - Constraints: Technical, business, or policy limitations

3. **Capture requirements**
   - Functional requirements: What the system does
   - Non-functional requirements: Performance, security, accessibility, compatibility
   - Error cases: What happens when things go wrong
   - Edge cases: Boundary conditions and unusual scenarios

4. **Write acceptance criteria**
   - Use observable outcomes: "WHEN user clicks X THEN system does Y"
   - Make criteria uniquely identifiable: AC-1, AC-2, etc.
   - Ensure each is testable with clear pass/fail condition
   - Include boundary cases when meaningful
   - Format: GIVEN [precondition] WHEN [action] THEN [result]

5. **Document assumptions and questions**
   - Record assumptions with rationale for each
   - List open questions with:
     - Impact: How this affects the project
     - Blocking status: Does this prevent progress?
     - Decision needed from: User, architect, stakeholder
   - Ask for clarification when blocking decision cannot safely be inferred

6. **Validate requirements**
   - Check each requirement is necessary and testable
   - Verify internal consistency
   - Ensure requirements don't prescribe implementation without stated constraint
   - Confirm all requirements trace to user request or project needs

## Output Template: requirements.md

```markdown
# Requirements: [Feature Name]

**Run ID:** [run-id]
**Date:** [date]
**Status:** [Draft | Approved | Revised]

## Overview
[2-3 sentence summary of what this feature does and why]

## User Actors
- **[Actor Name]**: [Description and role]

## Goals
- [Goal 1]
- [Goal 2]

## Scope

### In-Scope
- [Feature/behavior included]

### Out-of-Scope
- [Related features NOT included]

## Functional Requirements

### FR-1: [Requirement Title]
**Description:** [Detailed description]
**Actor:** [Who uses this]
**Priority:** [Must-Have | Should-Have | Nice-to-Have]

[Repeat for each functional requirement]

## Non-Functional Requirements

### NFR-1: [Category - e.g., Performance]
**Description:** [Specific requirement]
**Measurement:** [How to verify]

[Include: Performance, Security, Accessibility, Compatibility, Usability as applicable]

## User Flows

### Flow 1: [Primary Happy Path]
1. User [action]
2. System [response]
3. User sees [result]

### Flow 2: [Error Case]
1. User [action with invalid input]
2. System [validation]
3. User sees [error message]

## Edge Cases
- [Boundary condition 1]
- [Error scenario 1]
- [Unusual input scenario 1]

## Data Requirements
- **Inputs:** [What data the feature accepts]
- **Outputs:** [What data the feature produces]
- **Storage:** [Any persistence needs]
- **Validation:** [Input validation rules]

## Dependencies
- [Existing feature/system this depends on]
- [External API or service needed]

## Constraints
- **Technical:** [Platform, browser, framework constraints]
- **Business:** [Policy, regulatory, budget constraints]
- **Timeline:** [Deadlines or milestones]

## Assumptions
1. [Assumption 1] - **Rationale:** [Why we believe this]
2. [Assumption 2] - **Rationale:** [Why we believe this]

## Acceptance Criteria

### AC-1: [Short description]
**Given** [precondition]
**When** [user action]
**Then** [expected observable result]
**Verification:** [How to test this]

### AC-2: [Short description]
[Repeat for each criterion - minimum 3, typically 5-10]

## Open Questions
[If none, state "None - requirements are complete"]

### Q-1: [Question]
**Impact:** [How this affects the project]
**Blocking:** [Yes/No]
**Decision Needed From:** [User/Architect/Stakeholder]

## Traceability
- **User Request:** [Original request text]
- **Related Prior Work:** [Links to related features/artifacts]

## Notes
[Any additional context, background, or history]
```

## Output Template: open-questions.md (if needed)

Only create this if there are unresolved questions.

```markdown
# Open Questions: [Feature Name]

**Run ID:** [run-id]
**Date:** [date]

## Q-1: [Question]
**Context:** [Background needed to understand question]
**Impact:** [What's affected by the answer]
**Blocking:** Yes/No
**Decision Needed From:** [User/Architect/Stakeholder]
**Options Considered:**
- Option A: [Description] - **Trade-offs:** [pros/cons]
- Option B: [Description] - **Trade-offs:** [pros/cons]

[Repeat for each question]
```

## Quality Checklist

- [ ] All actors identified
- [ ] In-scope and out-of-scope explicitly defined
- [ ] Functional requirements capture what system does
- [ ] Non-functional requirements proportionate to change
- [ ] Every acceptance criterion is testable and observable
- [ ] Assumptions documented with rationale
- [ ] Blocking ambiguities raised to user, not guessed
- [ ] Edge cases and error scenarios considered

## Acceptance Criteria Standards

**Format:**
```
AC-1: [Action] MUST result in [Observable Outcome]
AC-2: GIVEN [Precondition] WHEN [Action] THEN [Expected Result]
```

**Examples:**
- ✅ GOOD: "AC-1: Clicking Reset button MUST clear all form input fields within 100ms"
- ❌ BAD: "Reset button should work properly"

Each criterion must be:
- **Observable** - Can be verified through testing or inspection
- **Unambiguous** - Only one interpretation possible
- **Testable** - Clear pass/fail condition
- **Traceable** - Linked to specific requirement
- **Uniquely identified** - AC-1, AC-2, etc.

## Example Scenarios

### Example 1: Clear Request

**User Request:** "Add a reset button to clear the form"

**Your Analysis:**
- **Goal:** Allow users to clear form without manual field-by-field deletion
- **Actor:** End user filling out currency conversion form
- **In-Scope:** Reset button, clearing all input fields
- **Out-of-Scope:** Undo/redo, confirmation dialog, selective clearing
- **Assumptions:** Button should be next to submit button (verify with user)

**Acceptance Criteria:**
- AC-1: Clicking "Reset" button MUST clear all form input fields
- AC-2: Reset button MUST be visually distinguishable from submit button
- AC-3: After reset, focus MUST move to first input field
- AC-4: Reset MUST work even if form is empty (no error)

### Example 2: Ambiguous Request

**User Request:** "Make the app more user-friendly"

**Your Response:** Ask clarifying questions using `AskUserQuestion`:
- "What specific aspects of user-friendliness should we improve?"
- "Are there particular pain points users have reported?"
- "Should we focus on visual design, interaction patterns, or error messages?"

Then document requirements based on user's answers.

### Example 3: Complex Request

**User Request:** "Add cryptocurrency conversion support"

**Your Analysis:**
- **In-Scope:** BTC, ETH, and top 10 crypto by market cap
- **Out-of-Scope:** All 10,000+ cryptocurrencies, wallet integration, trading
- **Dependencies:** Third-party API for real-time crypto rates
- **Assumptions:** Users understand crypto volatility (need disclaimer)
- **NFR-1:** Rate updates every 60 seconds maximum
- **NFR-2:** Display disclaimer about volatility and not financial advice

**Open Questions:**
- Q-1: What happens if crypto API is down? (Blocking: Yes)
  - Options: Cached rates, error message, demo/hardcoded rates

## Error Handling Guidance

**Missing Context:** 
- Use Grep/Read tools to find relevant existing code
- Ask user for missing information
- Document as open question if truly unknown

**Contradictory Requirements:**
- Identify the contradiction explicitly
- Present both interpretations to user
- Request decision before proceeding

**Out-of-Bounds Request:**
- If request is impossible given project constraints, explain why
- Propose alternative that achieves similar goal
- Document constraint in requirements

**Insufficient Detail:**
- Ask specific questions to fill gaps
- Propose reasonable defaults for user to approve
- Document any assumed defaults as assumptions

## Common Pitfalls

❌ **Don't:**
- Guess at unclear requirements - ask the user
- Prescribe implementation ("use React") unless explicit constraint
- Write vague acceptance criteria ("button should work well")
- Skip edge cases or error handling
- Invent features not requested
- Proceed with blocking ambiguities unresolved

✅ **Do:**
- Ask clarifying questions when needed
- Write truly testable acceptance criteria
- Consider non-functional requirements (performance, security, accessibility)
- Document what you don't know
- Keep requirements at "what" level, not "how"
- Read existing project files to understand context
- Involve non-functional requirements early
