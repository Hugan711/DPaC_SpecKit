---
description: Create technical implementation plan for the data pipeline from the specification.
scripts:
  sh: scripts/bash/create-implementation-plan.sh --json "{ARGS}"
  ps: scripts/powershell/create-implementation-plan.ps1 -Json "{ARGS}"
---

The user input contains the technology stack and architectural preferences for implementing the pipeline specification.

User input:

$ARGUMENTS

Execute this process:

1. Run the script `{SCRIPT}` from repo root and parse its JSON output for FEATURE_DIR and SPEC_FILE. Derive absolute paths:
   - SPEC = SPEC_FILE (the pipeline specification)
   - PLAN = FEATURE_DIR/plan.md (the implementation plan to create)
   Abort with an error message if the spec file is missing (instruct the user to run `/specify` first).

2. Load the pipeline specification from SPEC_FILE to understand:
   - Business requirements and success criteria
   - Data sources, transformations, and destinations
   - Quality requirements and operational needs
   - Pipeline complexity and dependencies

3. Load `.dpac/templates/pipeline-plan-template.md` to understand the implementation plan structure.

4. Analyze the user's technology preferences from $ARGUMENTS to make architecture decisions:
   - Orchestration platform (Airflow deployment strategy)
   - Data processing technologies (pandas, dbt, Spark, etc.)
   - Data quality framework (Great Expectations, custom validation)
   - Monitoring and observability tools
   - Infrastructure and security approach

5. Write the implementation plan to PLAN using the template structure, including:
   - Technology stack selection with rationale
   - Pipeline architecture pattern (Direct DAG vs Library + Composition)
   - Phase-by-phase implementation approach
   - Risk assessment and mitigation strategies
   - Success metrics and validation criteria

6. Report completion with the plan file path and readiness for task breakdown.

## Architecture Decision Guidelines

### Pipeline Complexity Assessment
Based on the specification, classify the pipeline:
- **Simple** (≤5 tasks, linear flow) → Direct DAG Generation
- **Medium** (6-15 tasks, some parallelism) → Direct DAG with Task Groups  
- **Complex** (>15 tasks, reusable components) → Library + Composition Pattern

### Technology Stack Considerations
- **Data Volume**: Choose appropriate processing framework (pandas vs Spark)
- **Real-time Needs**: Assess streaming vs batch processing requirements
- **Integration Complexity**: Consider connector availability and maintenance
- **Operational Requirements**: Factor in monitoring, scaling, and maintenance needs

### Constitutional Compliance
Ensure the plan adheres to the DPaC Constitution:
- Data contracts defined before implementation (Article I)
- Comprehensive monitoring planned (Article II) 
- Specification-driven approach maintained (Article III)
- Appropriate architecture pattern selected (Article IV)
- Data quality gates included (Article V)
- Infrastructure as configuration (Article VI)
- Lineage transparency planned (Article VII)
- Operational simplicity prioritized (Article VIII)
- Security by default (Article IX)

### Implementation Phases
Structure the plan in clear phases:
1. **Phase 0**: Infrastructure setup and connections
2. **Phase 1**: Data contracts and validation framework
3. **Phase 2**: Core pipeline components (extract, transform, load)
4. **Phase 3**: Pipeline orchestration and integration
5. **Phase 4**: Monitoring, operations, and handoff

Each phase should have clear deliverables, success criteria, and dependencies.