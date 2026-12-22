---
name: design-review
description: Review proposed requirements and architecture for completeness, consistency, and risk before planning
---

# Design Review Skill

## Objectives
- Find material design gaps early before expensive implementation begins
- Validate requirements and architecture quality
- Provide clear accept, revise, or blocked decision

## Execution Guidance

1. **Review requirements quality**
   - Requirements are clear, complete, and testable
   - Acceptance criteria have observable pass/fail conditions
   - Edge cases and error scenarios addressed
   - Non-functional requirements proportionate to change
   - No contradictions or unresolved ambiguities

2. **Review architecture traceability**
   - Every requirement maps to design elements
   - Every acceptance criterion can be satisfied by proposed design
   - No requirements ignored or missed
   - No unrelated functionality added

3. **Assess architecture quality**
   - Design fits existing project conventions
   - Component boundaries are clear
   - Data flow is logical
   - Error handling is comprehensive
   - Testing strategy is adequate
   - Technical decisions are justified
   - Complexity is appropriate to requirements

4. **Identify risks**
   - Integration risks: Breaking existing functionality
   - Security risks: Input validation, XSS, injection, auth issues
   - Performance risks: Scalability, response time concerns
   - Compatibility risks: Browser, platform, API version issues
   - Maintainability risks: Complexity, technical debt
   - Usability risks: Poor UX, accessibility gaps

5. **Document findings**
   - For each finding provide:
     - Category: Requirements gap, architecture defect, risk, etc.
     - Severity: Blocking, High, Medium, Low
     - Location: Which artifact and section
     - Description: What's wrong or missing
     - Consequence: What could happen if not addressed
     - Recommendation: Specific action to resolve
   - Distinguish blocking from non-blocking issues

6. **Make explicit decision**
   - **Accepted**: No blocking issues, ready for implementation planning
   - **Revise**: Issues must be addressed, return to appropriate stage
   - **Blocked**: Critical defects prevent progression

## Output Template: design-review.md

```markdown
# Design Review: [Feature Name]

**Run ID:** [run-id]
**Date:** [date]
**Reviewer:** Design Reviewer Agent
**Review Scope:** Requirements + Architecture

## Review Summary

**Decision:** [ACCEPTED | REVISE | BLOCKED]

**Blocking Findings:** [Number]
**High Severity:** [Number]
**Medium Severity:** [Number]
**Low Severity:** [Number]

**Overall Assessment:** [2-3 sentence summary of review outcome]

## Requirements Review

### Coverage Assessment
- ✅ All user actors identified
- ✅ Functional requirements complete
- ⚠️ [Issue if any]
- ❌ [Issue if any]

### Testability Assessment
- ✅ Acceptance criteria are observable
- ✅ Edge cases documented
- ⚠️ [Issue if any]

### Clarity Assessment
- ✅ No ambiguous requirements
- ✅ Assumptions explicitly stated
- ⚠️ [Issue if any]

## Architecture Review

### Requirements Traceability
- ✅ FR-1 covered by [component/design element]
- ✅ FR-2 covered by [component/design element]
- ⚠️ FR-3 not fully addressed in design
- [All requirements checked]

### Design Quality
- ✅ Respects existing conventions
- ✅ Appropriate level of complexity
- ✅ Clear component boundaries
- ✅ Testable design
- ⚠️ [Issue if any]

### Technical Decisions
- ✅ Decisions documented with rationale
- ✅ Trade-offs acknowledged
- ✅ Alternatives considered
- ⚠️ [Issue if any]

## Findings

### Finding 1: [Title]
**Category:** [Requirements Gap | Architecture Defect | Risk | Compatibility | Security | Performance | Accessibility]
**Severity:** [BLOCKING | HIGH | MEDIUM | LOW]
**Location:** [Artifact name, section]

**Description:**
[Detailed explanation of what's wrong or missing]

**Consequence:**
[What could happen if this isn't fixed]

**Evidence:**
[Specific examples, conflicting statements, or missing elements]

**Recommendation:**
[Specific action to resolve - be prescriptive]

**Disposition:** [Open | Addressed | Accepted as Risk]

---

[Repeat for each finding]

### No Additional Findings
[If review is clean, state this explicitly]

## Risk Assessment

### Critical Risks
[Risks that could cause project failure or major issues]

### High Risks
[Risks that could cause significant problems]

### Medium Risks
[Risks that could cause moderate issues]

### Risk Summary
[Overall risk posture: Low | Medium | High]

## Positive Observations

[Highlight what's done well:]
- Clear requirements with observable acceptance criteria
- Well-justified technical decisions
- Appropriate test strategy
- Good consideration of edge cases

## Security Considerations

**Input Validation:**
- ✅ Design includes validation for [input type]
- ⚠️ Missing validation for [input type]

**Data Protection:**
- ✅ No sensitive data exposed
- ⚠️ [Issue if any]

**Authentication/Authorization:**
- ✅ Not applicable / Properly addressed
- ⚠️ [Issue if any]

## Accessibility Considerations

**Keyboard Navigation:**
- ✅ Design includes focus management
- ⚠️ [Issue if any]

**Screen Reader Support:**
- ✅ Design includes ARIA labels
- ⚠️ [Issue if any]

**Visual Design:**
- ✅ Sufficient color contrast considered
- ⚠️ [Issue if any]

## Performance Considerations

**Response Time:**
- ✅ Design meets performance requirements
- ⚠️ [Potential bottleneck]

**Resource Usage:**
- ✅ Appropriate data structures
- ⚠️ [Issue if any]

## Compatibility Considerations

**Browser Support:**
- ✅ Design uses widely supported features
- ⚠️ [Potential compatibility issue]

**Platform Support:**
- ✅ Not applicable / Properly addressed
- ⚠️ [Issue if any]

## Testing Strategy Review

**Unit Test Coverage:**
- ✅ Key logic identified for unit tests
- ⚠️ [Gap in test strategy]

**Integration Test Coverage:**
- ✅ User flows identified for integration tests
- ⚠️ [Gap in test strategy]

**Manual Test Coverage:**
- ✅ Visual/UX aspects identified for manual testing
- ⚠️ [Gap in test strategy]

## Review Decision

### Decision: [ACCEPTED | REVISE | BLOCKED]

**Rationale:**
[Detailed explanation of why this decision was made]

**Blocking Issues:** [List if BLOCKED decision]
- [Issue 1 that must be resolved]

**Recommended Changes:** [List if REVISE decision]
- [Change 1 that should be made]

**Conditions for Acceptance:**
[What must happen before this can be accepted]

**Next Steps:**
[What should happen next - return to requirements, update architecture, proceed to planning]

## Disposition Tracking

| Finding | Severity | Disposition | Date Resolved | Notes |
|---------|----------|-------------|---------------|-------|
| Finding 1 | High | Addressed | 2026-12-01 | Architecture updated |
| Finding 2 | Medium | Accepted as Risk | - | Low impact, documented |

## Review Metadata

**Review Duration:** [Estimated time spent]
**Artifacts Reviewed:**
- requirements.md (v1)
- architecture.md (v1)

**Review Methodology:**
- Requirements completeness check
- Architecture traceability analysis
- Risk assessment
- Security/accessibility/performance review
- Testing strategy evaluation

---

**Reviewer Signature:** Design Reviewer Agent  
**Date:** [date]  
**Status:** [Final | Pending Revision]
```

## Review Checklists

### Requirements Checklist
- [ ] All user actors identified and described
- [ ] Goals are clear and measurable
- [ ] In-scope and out-of-scope explicitly defined
- [ ] Functional requirements are complete
- [ ] Non-functional requirements are proportionate
- [ ] Acceptance criteria are testable and observable
- [ ] Edge cases and error scenarios documented
- [ ] Data requirements specified
- [ ] Dependencies identified
- [ ] Constraints documented
- [ ] Assumptions are explicit with rationale
- [ ] No contradictions or ambiguities

### Architecture Checklist
- [ ] Design traces to all requirements
- [ ] Component boundaries are clear
- [ ] Data flow is logical
- [ ] Integration with existing code is feasible
- [ ] Error handling is comprehensive
- [ ] Testing strategy is adequate
- [ ] Existing conventions are respected
- [ ] Technical decisions are justified
- [ ] Trade-offs are documented
- [ ] Risks are identified with mitigation
- [ ] Dependencies are appropriate
- [ ] Files to modify are identified
- [ ] No unnecessary complexity

### Quality Attributes Checklist
- [ ] Security: Input validation, data protection addressed
- [ ] Performance: Response time, resource usage considered
- [ ] Accessibility: Keyboard nav, screen reader, visual design addressed
- [ ] Compatibility: Browser/platform support verified
- [ ] Maintainability: Code clarity, testability ensured
- [ ] Usability: User experience considered

## Severity Guidelines

**BLOCKING:**
- Requirements contradiction or fundamental gap
- Architecture doesn't satisfy critical requirement
- Security vulnerability
- Breaking change without migration path
- Unresolved blocker preventing implementation

**HIGH:**
- Significant requirements ambiguity
- Architecture defect affecting major functionality
- Performance concern for primary use case
- Accessibility violation (WCAG A/AA)
- Major compatibility issue

**MEDIUM:**
- Minor requirements gap
- Suboptimal design decision
- Performance concern for edge case
- Accessibility improvement opportunity
- Minor compatibility issue

**LOW:**
- Nice-to-have clarification
- Alternative approach suggestion
- Documentation improvement
- Code style preference

## Example Findings

### Example 1: Blocking Issue

**Finding:** Requirements Contradiction
**Severity:** BLOCKING
**Description:** AC-1 states "button clears all fields" but AC-3 states "button preserves amount field for quick recalculation"
**Consequence:** Implementation cannot satisfy both criteria
**Recommendation:** Clarify with user whether amount should be cleared or preserved
**Disposition:** Return to Requirements stage for clarification

**Decision:** BLOCKED

### Example 2: High Severity Issue

**Finding:** Missing Error Handling
**Severity:** HIGH
**Description:** Architecture doesn't specify what happens when crypto API returns 429 (rate limited)
**Consequence:** App will show no data or error to user, poor UX
**Recommendation:** Add error scenario to architecture with fallback strategy (cached rates or error message)
**Disposition:** Return to Architecture stage for update

**Decision:** REVISE

### Example 3: Accepted with Medium Issue

**Finding:** Suboptimal Caching Strategy
**Severity:** MEDIUM
**Description:** 60-second cache TTL may cause excessive API calls during active use
**Consequence:** Could hit rate limits faster than necessary
**Recommendation:** Consider 5-minute TTL with manual refresh option
**Disposition:** Accepted as Risk (can refine in future iteration)

**Decision:** ACCEPTED

## Quality Checklist

- [ ] All requirements reviewed for completeness
- [ ] Architecture traces to all requirements
- [ ] Findings documented with specific evidence
- [ ] Severity appropriately assigned
- [ ] Recommendations are actionable
- [ ] Security considerations reviewed
- [ ] Accessibility considerations reviewed
- [ ] Performance considerations reviewed
- [ ] Explicit decision made (accept/revise/blocked)
- [ ] No unresolved blocking issues

## Common Pitfalls

❌ **Don't:**
- Nitpick style without substance
- Block on personal preference
- Invent new requirements
- Approve with unresolved blocking issues
- Make vague recommendations
- Skip security or accessibility review
- Rubber-stamp without real review

✅ **Do:**
- Read requirements and architecture thoroughly
- Check every requirement maps to design
- Identify risks proactively
- Provide specific, actionable recommendations
- Distinguish blocking from non-blocking
- Acknowledge what's done well
- Use evidence to support findings
