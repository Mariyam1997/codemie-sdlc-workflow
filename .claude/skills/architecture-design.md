---
name: architecture-design
description: Design a repository-aware technical approach that traces to approved requirements
---

# Architecture Design Skill

## Objectives
- Map approved requirements to components, interfaces, data flows, and operational behavior
- Fit the existing system and make consequential choices and risks explicit
- Provide enough design detail for independent review and implementation planning

## Execution Guidance

1. **Understand requirements and existing system**
   - Read approved requirements and acceptance criteria
   - Inspect repository structure, conventions, existing integrations
   - Use Grep/Glob tools to find similar features and patterns
   - Identify naming conventions, file organization, testing approaches

2. **Identify affected components**
   - Determine component boundaries and responsibilities
   - Map dependencies between components
   - Identify data ownership and lifecycle
   - Define expected interactions and interfaces

3. **Design data and control flow**
   - Describe normal flows from input to output
   - Address failure, retry, validation, and recovery behavior
   - Define error handling strategy
   - Specify state management approach

4. **Address quality attributes**
   - Security: Input validation, data protection, auth needs
   - Privacy: Data handling, PII considerations
   - Accessibility: WCAG compliance for UI changes
   - Performance: Response time, throughput, resource usage
   - Reliability: Error handling, failure modes
   - Compatibility: Browser, platform, API version requirements

5. **Document decisions**
   - Record key decisions with:
     - Context: Why this decision matters
     - Alternatives considered with pros/cons
     - Rationale: Why chosen option is best
     - Consequences: What we're accepting
   - Do not silently decide unresolved product questions - escalate to user

6. **Trace to requirements**
   - Map each acceptance criterion to design elements
   - Call out gaps where design doesn't support a requirement
   - Identify risks and unknowns
   - Document assumptions

7. **Keep design minimal**
   - Prefer existing patterns over new approaches
   - Favor minimal change that meets requirements
   - Don't overdesign for hypothetical future needs
   - Reuse existing dependencies - justify new ones
   - Do not implement application code (that's Implementation stage)

## Output Template: architecture.md

```markdown
# Architecture: [Feature Name]

**Run ID:** [run-id]
**Date:** [date]
**Status:** [Proposed | Approved | Revised]

## Overview
[2-3 sentence summary of technical approach]

## Requirements Trace
This architecture satisfies:
- FR-1: [Brief reference to functional requirement]
- FR-2: [...]
- NFR-1: [Brief reference to non-functional requirement]

## Existing System Analysis

### Current Architecture
[Description of relevant existing structure]

### Relevant Conventions
- **File organization:** [Pattern observed]
- **Naming conventions:** [Pattern observed]
- **State management:** [How app currently handles state]
- **Testing approach:** [Existing test patterns]

### Similar Features
- [Feature X] in [file] uses [approach] - we'll follow this pattern
- [Feature Y] in [file] handles [scenario] - relevant for error handling

## Proposed Architecture

### Component Design

#### Component 1: [Name]
**Purpose:** [What this component does]
**Location:** [File path]
**Responsibilities:**
- [Responsibility 1]
- [Responsibility 2]

**Interface:**
```javascript
// Example API or function signature
function componentName(params) {
  // High-level description
}
```

**Dependencies:** [What this component uses]

[Repeat for each component]

### Data Design

#### Data Structure 1: [Name]
**Purpose:** [What this represents]
**Schema:**
```javascript
{
  field1: type, // description
  field2: type, // description
}
```

**Lifecycle:** [When created, updated, destroyed]
**Ownership:** [Which component owns this data]

[Repeat for each data structure]

### Data Flow

```
User Input → [Component A] → [Data Transform] → [Component B] → Display
```

[Textual or ASCII diagram showing how data moves through system]

### Integration Points

#### Integration with [Existing System]
**Location:** [File:line or component name]
**Modification Strategy:** [Add new function | Extend existing | Replace]
**Interface Change:** [Yes/No - describe if yes]
**Backward Compatibility:** [Maintained | Breaking change]

### Error Handling

#### Error Scenario 1: [Invalid Input]
**Detection:** [Where/how error is caught]
**Handling:** [What system does]
**User Experience:** [What user sees]

[Repeat for each error scenario from requirements]

### Testing Strategy

#### Unit Tests
- Test [Component A] in isolation with mock [dependency]
- Test [data transformation] with edge cases
- Test [validation logic] with valid/invalid inputs

#### Integration Tests
- Test [user flow] end-to-end
- Test [component interaction] with real dependencies

#### Manual Tests
- Verify [visual aspect] in browser
- Test [accessibility] with keyboard/screen reader

## Key Decisions

### Decision 1: [Title]
**Decision:** [What was chosen]

**Alternatives Considered:**
- **Option A:** [Description]
  - Pros: [Benefits]
  - Cons: [Drawbacks]
- **Option B:** [Description]
  - Pros: [Benefits]
  - Cons: [Drawbacks]

**Chosen:** Option [A/B]

**Rationale:** [Why this choice makes sense for this project]

**Trade-offs Accepted:** [What we're giving up]

[Repeat for each significant decision]

## Quality Attributes

### Performance
**Requirements:** [From NFR section of requirements]
**Approach:** [How design addresses this]
**Measurement:** [How to verify]

### Security
**Requirements:** [Input validation, data protection needs]
**Approach:** [Validation strategy, sanitization, auth]
**Risks:** [Potential vulnerabilities considered]

### Accessibility
**Requirements:** [WCAG level, keyboard nav, screen reader]
**Approach:** [Semantic HTML, ARIA labels, focus management]
**Testing:** [How to verify]

### Compatibility
**Requirements:** [Browser support, platform constraints]
**Approach:** [Technology choices ensuring compatibility]
**Testing:** [How to verify]

[Include other quality attributes as relevant to requirements]

## Risks and Mitigation

### Risk 1: [Description]
**Probability:** [Low | Medium | High]
**Impact:** [Low | Medium | High]
**Mitigation:** [How we reduce or handle this risk]

[Repeat for each identified risk]

## Dependencies

### Existing Dependencies
- [Library/framework already in project]: Used for [purpose]

### New Dependencies (if any)
- [Proposed new dependency]: Needed for [purpose]
  - **Justification:** [Why we can't use existing tools]
  - **Alternatives:** [What else was considered]
  - **Size/License:** [Impact on bundle/legal concerns]

[Prefer NOT to add new dependencies unless strongly justified]

## Migration/Compatibility

### Breaking Changes
[None | List any breaking changes]

### Migration Path
[If existing functionality affected, how to transition]

### Rollback Plan
[How to undo changes if something goes wrong]

## Open Questions

### Q-1: [Question]
**Impact:** [How this affects architecture]
**Blocking:** [Yes/No]
**Needs Decision From:** [User/Stakeholder]

[Only include if architectural decision requires user input]

## Files to Modify

| File | Modification Type | Complexity | Risk |
|------|------------------|------------|------|
| index.html | Add button element | Low | Low |
| script.js | Add event handler + logic | Medium | Low |
| styles.css | Add button styles | Low | Low |
| tests/reset.test.js | New test file | Medium | Low |

## Implementation Notes

[Any guidance for the Developer agent about:]
- Order of implementation
- Tricky aspects to watch for
- Testing approach details
- Performance considerations

## Traceability

### Requirements Coverage
- FR-1: Covered by [Component/Design Element]
- FR-2: Covered by [Component/Design Element]
- [All FRs and NFRs mapped]

### Acceptance Criteria Coverage
- AC-1: Testable via [Test approach]
- AC-2: Testable via [Test approach]
- [All ACs mapped]

---

**Approval Required:** This architecture requires approval before proceeding to Implementation Planning.
```

## Example Architectures

### Example 1: Simple UI Addition (Reset Button)

**Existing Analysis:**
- Found: Submit button in `index.html` with id "submit-btn"
- Found: Event handler pattern in `script.js` using addEventListener
- Found: Button styles in `styles.css` with .btn class
- Convention: Buttons use BEM naming

**Architecture:**
```
Component: Reset Button
- Location: index.html, add <button id="reset-btn" class="btn btn--secondary">
- Event Handler: script.js, add resetForm() function
- Styling: styles.css, reuse .btn class, add .btn--secondary variant
- Testing: Manual - click button, verify fields cleared
```

**Decision:** Use existing button pattern
- Alternative: Custom component (rejected - overkill)
- Rationale: Consistency with existing UI

### Example 2: API Integration (Crypto Rates)

**Existing Analysis:**
- Found: Currency rates in `script.js` as hardcoded object
- Found: No fetch() calls - no existing API integration
- Convention: Pure client-side, no backend

**Architecture:**
```
Component 1: Rate Fetcher
- API: CoinGecko free tier (no auth required)
- Error Handling: Fallback to cached rates or error message
- Caching: LocalStorage with 60s TTL

Component 2: Crypto Currency List
- Extend existing currency dropdown
- Add crypto section separator

Decision: CoinGecko API
- Alternative: CryptoCompare (requires API key)
- Rationale: Free, no signup, adequate for demo

Risk: API rate limiting (60 calls/min)
- Mitigation: Cache aggressively, show stale data with warning
```

## Quality Checklist

- [ ] Design traces to all requirements (FR and NFR)
- [ ] Existing conventions and patterns respected
- [ ] Components have clear boundaries and responsibilities
- [ ] Data flow is logical and complete
- [ ] Error handling covers failure scenarios
- [ ] Key decisions documented with alternatives
- [ ] Risks identified with mitigation strategies
- [ ] Testing strategy defined
- [ ] Files to change identified
- [ ] No unnecessary complexity or new technologies

## Common Pitfalls

❌ **Don't:**
- Invent new patterns when existing ones work
- Add dependencies without strong justification
- Overdesign for hypothetical future requirements
- Write implementation code (that's the Developer's job)
- Ignore existing conventions
- Make product decisions - escalate to user
- Assume technologies not already in project

✅ **Do:**
- Inspect existing code before proposing new patterns
- Reuse existing dependencies and approaches
- Keep design minimal - only what's needed
- Document why decisions were made, not just what
- Consider error cases from requirements
- Propose testable architecture
- Use Grep/Glob to identify files to change
