---
description: Create or update the data pipeline development constitution and principles.
scripts:
  sh: scripts/bash/update-constitution.sh --json "{ARGS}"
  ps: scripts/powershell/update-constitution.ps1 -Json "{ARGS}"
---

Create or update the organizational principles and development standards that will govern all data pipeline development in this project.

User input:

$ARGUMENTS

Execute this process:

1. Run the script `{SCRIPT}` from repo root and parse its JSON output for CONSTITUTION_FILE path.
   **IMPORTANT** You must only run this script once to get the file path.

2. If CONSTITUTION_FILE exists, read the current constitution to understand existing principles.

3. Based on user input, either:
   - **Create new constitution**: Use `.dpac/memory/constitution.md` as the base template
   - **Update existing**: Modify specific principles while preserving structure
   - **Add principles**: Extend with new organizational requirements

4. Ensure the constitution covers these essential areas for data pipeline development:

   **Core Development Principles**
   - Data-first development approach
   - Specification-driven implementation
   - Quality and validation requirements
   - Observability and monitoring standards

   **Architectural Standards**
   - Pipeline complexity thresholds
   - Technology stack guidelines
   - Security and compliance requirements
   - Performance and scaling standards

   **Operational Requirements**
   - Error handling and recovery standards
   - Deployment and rollback procedures
   - Monitoring and alerting requirements
   - Documentation standards

   **Quality Gates**
   - Specification completeness criteria
   - Implementation readiness checkpoints
   - Production deployment standards
   - Post-deployment validation requirements

5. Write the updated constitution to CONSTITUTION_FILE, ensuring:
   - Clear, enforceable principles
   - Specific quality gates and checkpoints
   - Rationale for each principle
   - Examples and implementation guidance

6. Report completion with the constitution file path and summary of changes made.

## Constitution Development Guidelines

### Principle Characteristics
- **Enforceable**: Each principle should have clear compliance criteria
- **Specific to Data Pipelines**: Address unique challenges of data engineering
- **Organizationally Relevant**: Reflect your team's needs and constraints
- **Measurable**: Include concrete quality gates and checkpoints

### Essential Constitutional Areas

#### Data Governance
- Data lineage and traceability requirements
- Data quality standards and validation
- Security and privacy compliance
- Data retention and lifecycle management

#### Technical Standards  
- Orchestration platform standards (Airflow best practices)
- Code organization and reusability patterns
- Testing and validation requirements
- Performance and scalability guidelines

#### Operational Excellence
- Monitoring and observability requirements
- Error handling and recovery procedures
- Deployment and change management
- Documentation and knowledge management

#### Development Process
- Specification-driven development workflow
- Code review and approval processes
- Testing and quality assurance standards
- Continuous improvement practices

### Organizational Customization
Tailor the constitution to your organization:
- **Compliance Requirements**: Industry regulations (GDPR, SOX, HIPAA)
- **Technology Constraints**: Approved tools and platforms
- **Operational Constraints**: SLA requirements, resource limitations
- **Team Structure**: Roles, responsibilities, and approval workflows

The constitution serves as the foundation for all subsequent pipeline development and ensures consistency across projects.