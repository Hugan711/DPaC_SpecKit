---
description: Create or update the data pipeline specification from a natural language description.
scripts:
  sh: scripts/bash/create-new-pipeline.sh --json "{ARGS}"
  ps: scripts/powershell/create-new-pipeline.ps1 -Json "{ARGS}"
---

The user input to you can be provided directly by the agent or as a command argument - you **MUST** consider it before proceeding with the prompt (if not empty).

User input:

$ARGUMENTS

The text the user typed after `/specify` in the triggering message **is** the pipeline description. Assume you always have it available in this conversation even if `{ARGS}` appears literally below. Do not ask the user to repeat it unless they provided an empty command.

Given that pipeline description, do this:

1. Run the script `{SCRIPT}` from repo root and parse its JSON output for BRANCH_NAME and SPEC_FILE. All file paths must be absolute.
  **IMPORTANT** You must only ever run this script once. The JSON is provided in the terminal as output - always refer to it to get the actual content you're looking for.

2. Load `.dpac/templates/pipeline-spec-template.md` to understand required sections.

3. Write the pipeline specification to SPEC_FILE using the template structure, replacing placeholders with concrete details derived from the pipeline description (arguments) while preserving section order and headings.

4. Report completion with branch name, spec file path, and readiness for the next phase.

Note: The script creates and checks out the new branch and initializes the spec file before writing.

## Key Guidelines for Pipeline Specifications

### Focus Areas
- **Business Process**: What business problem does this pipeline solve?
- **Data Flow**: Source → Transformation → Destination with clear schemas
- **Quality Requirements**: Data validation, quality checks, monitoring needs
- **Operational Needs**: Schedule, SLAs, error handling, alerting

### Mark Ambiguities Clearly
Use `[NEEDS CLARIFICATION: specific question]` for any unclear aspects:
- Undefined data sources or connection details
- Vague transformation logic or business rules
- Missing data quality requirements
- Unclear scheduling or operational requirements

### Avoid Implementation Details
Do NOT include:
- Specific Airflow operators or task configurations
- Database connection strings or infrastructure details  
- Code snippets or technical implementation
- Tool-specific configurations

### Pipeline Complexity Assessment
Consider the pipeline complexity to guide later implementation:
- **Simple**: Linear flow, single source, basic transformations
- **Medium**: Multiple sources, some parallelism, moderate business logic
- **Complex**: Many dependencies, shared components, advanced processing

The specification should be implementable by a data engineer who understands the business requirements but needs technical guidance on the "how".