# Agent/Skill Refactoring Plan

## Analysis Summary

After reviewing all 9 agent files and 8 skill files, I identified extensive duplication between agents and their corresponding skills:

### Duplication Patterns Found

1. **Template Content**: Both agents and skills contain detailed markdown templates
2. **Execution Steps**: Detailed "how-to" guidance duplicated in both
3. **Quality Checklists**: Same checklists appear in agents and skills
4. **Best Practices**: Do/Don't lists repeated
5. **Examples**: Code examples and scenarios duplicated
6. **Output Formats**: Artifact structure documented in both places

### Files with Significant Duplication

| Agent | Skill | Duplication Level |
|-------|-------|-------------------|
| requirements-analyst.md (329 lines) | requirements-analysis.md (100 lines) | HIGH - Templates, checklists, examples |
| software-architect.md (443 lines) | architecture-design.md (115 lines) | HIGH - Templates, decisions, examples |
| design-reviewer.md (Unknown) | design-review.md (137 lines) | HIGH - Findings format, severity guidelines |
| implementation-planner.md (Unknown) | implementation-planning.md (146 lines) | HIGH - Task templates, sizing guidelines |
| developer.md (Unknown) | implementation.md (172 lines) | HIGH - Code principles, testing principles |
| code-reviewer.md (Unknown) | code-review.md (193 lines) | HIGH - Severity guidelines, review checklist |
| qa-engineer.md (Unknown) | verification.md (201 lines) | HIGH - Evidence standards, verification methods |
| release-manager.md (Unknown) | github-pr.md (243 lines) | HIGH - Authorization flow, PR templates |
| sdlc-orchestrator.md (380 lines) | N/A | No duplication - unique orchestrator logic |

## Refactoring Strategy

### Phase 1: Move Detailed Content to Skills
- Detailed execution guidance
- Templates and formats
- Quality checklists
- Best practices (Do/Don't lists)
- Examples and code snippets
- Severity/complexity guidelines

### Phase 2: Streamline Agents
Keep only:
- Agent identity and role
- High-level responsibilities
- Tool list
- Inputs/outputs summary
- Skill references
- Gate criteria
- Handoff protocol

### Phase 3: Validation
- Run existing tests
- Verify skill references work
- Check no circular dependencies
- Confirm orchestrator still works

## Implementation Order

1. requirements-analyst + requirements-analysis
2. software-architect + architecture-design
3. design-reviewer + design-review
4. implementation-planner + implementation-planning
5. developer + implementation
6. code-reviewer + code-review
7. qa-engineer + verification
8. release-manager + github-pr
9. Validation and testing
