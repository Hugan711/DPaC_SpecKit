---
description: Generate actionable task breakdown from the implementation plan.
scripts:
  sh: scripts/bash/create-task-breakdown.sh --json "{ARGS}"
  ps: scripts/powershell/create-task-breakdown.ps1 -Json "{ARGS}"
---

Generate a detailed task breakdown for implementing the data pipeline based on the specification and implementation plan.

User input:

$ARGUMENTS

Execute this process:

1. Run the script `{SCRIPT}` from repo root and parse its JSON output for FEATURE_DIR, SPEC_FILE, and PLAN_FILE. Derive absolute paths:
   - SPEC = SPEC_FILE (pipeline specification)
   - PLAN = PLAN_FILE (implementation plan)
   - TASKS = FEATURE_DIR/tasks.md (task breakdown to create)
   Abort with error if spec.md or plan.md are missing (instruct user to run prerequisites).

2. Load both the specification and implementation plan to understand:
   - Business requirements and technical architecture
   - Selected technology stack and architecture pattern
   - Implementation phases and deliverables
   - Risk factors and complexity assessment

3. Generate detailed, actionable tasks organized by implementation phase:

   **Phase 0: Infrastructure & Setup**
   - Airflow environment configuration tasks
   - Connection setup and credential management
   - Monitoring infrastructure initialization
   - Security and access control setup

   **Phase 1: Data Contracts & Validation**
   - Schema definition tasks for inputs/outputs
   - Data quality framework implementation
   - Contract test creation
   - Validation rule implementation

   **Phase 2: Core Pipeline Components**
   - Data extraction component development
   - Transformation logic implementation
   - Data loading component development
   - Error handling and retry logic

   **Phase 3: Pipeline Orchestration** 
   - Airflow DAG creation (Direct or Composition pattern)
   - Task dependency configuration
   - Parameter and variable management
   - Integration testing setup

   **Phase 4: Operations & Monitoring**
   - Lineage tracking implementation
   - Monitoring dashboard creation
   - Alerting configuration
   - Documentation and handoff

4. For each task, provide:
   - Clear, actionable description
   - Acceptance criteria
   - Dependencies on other tasks
   - Estimated effort/complexity
   - Required skills/tools
   - Validation steps

5. Include specific file paths and naming conventions based on the architecture pattern:
   - **Direct DAG**: `generated/dags/{pipeline_name}_dag.py`
   - **Library Pattern**: `generated/libraries/{domain}_pipeline/` + `generated/dags/{pipeline_name}_dag.py`

6. Report completion with task file path and readiness for implementation.

## Task Quality Guidelines

### Task Characteristics
- **Actionable**: Clear "what to do" with specific deliverables
- **Testable**: Include validation criteria and acceptance tests
- **Sized Appropriately**: Tasks should be completable in 1-4 hours
- **Independent**: Minimize blocking dependencies where possible
- **Traceable**: Link back to specification requirements

### Constitutional Compliance Tasks
Include specific tasks to enforce constitutional principles:
- Data contract definition and validation (Article I)
- Monitoring and observability implementation (Article II)
- Test-first development approach (Article III)
- Architecture pattern implementation (Article IV)
- Quality gate implementation (Article V)
- Configuration management (Article VI)
- Lineage tracking setup (Article VII)
- Airflow best practices (Article VIII)
- Security implementation (Article IX)

### Code Generation Preparation
Structure tasks to prepare for the `/implement` command:
- File structure creation
- Template identification and customization
- Configuration parameter definition
- Test data and scenarios preparation
- Deployment and validation procedures

Each task should contribute to generating production-ready, maintainable pipeline code.