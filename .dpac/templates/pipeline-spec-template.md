# Data Pipeline Specification: [PIPELINE_NAME]

**Pipeline Branch**: `[###-pipeline-name]`  
**Created**: [DATE]  
**Status**: Draft  
**Input**: User description: "$ARGUMENTS"

## Execution Flow (main)
```
1. Parse user description from Input
   → If empty: ERROR "No pipeline description provided"
2. Extract key pipeline components from description
   → Identify: data sources, transformations, destinations, schedule
3. For each unclear aspect:
   → Mark with [NEEDS CLARIFICATION: specific question]
4. Fill Business Process & Requirements section
   → If no clear business goal: ERROR "Cannot determine business purpose"
5. Generate Data Flow & Transformations
   → Each transformation must be testable
   → Mark ambiguous transformation logic
6. Identify Data Contracts (input/output schemas)
7. Run Review Checklist
   → If any [NEEDS CLARIFICATION]: WARN "Spec has uncertainties"
   → If implementation details found: ERROR "Remove tech details"
8. Return: SUCCESS (spec ready for planning)
```

---

## ⚡ Quick Guidelines

### Specification Focus
- **Business process first**: What problem does this pipeline solve?
- **Data-driven**: Define inputs, outputs, and transformations clearly
- **Quality requirements**: What validation and monitoring is needed?
- **Operational needs**: Schedule, SLAs, error handling requirements

### Section Requirements
- **Mandatory sections**: Must be completed for every pipeline
- **Optional sections**: Include only when relevant to the pipeline
- When a section doesn't apply, remove it entirely (don't leave as "N/A")

### For AI Generation
When creating this spec from a user prompt:
1. **Mark all ambiguities**: Use [NEEDS CLARIFICATION: specific question] for any assumption you'd need to make
2. **Don't guess**: If the prompt doesn't specify something (e.g., "daily reports" without specifying data sources), mark it
3. **Think like a data engineer**: Every vague requirement should fail the "implementable and testable" checklist item
4. **Common underspecified areas**:
   - Data source connection details and schemas
   - Transformation business logic and edge cases  
   - Data quality rules and validation criteria
   - Error handling and retry strategies
   - Performance and scalability requirements
   - Data retention and lifecycle policies

---

## Business Process & Requirements *(mandatory)*

### Business Goal
[What business problem does this pipeline solve? Who are the stakeholders?]

### Success Criteria
[How will you measure if this pipeline is successful?]
- **Data Quality**: [What constitutes "good data" for this use case?]
- **Performance**: [Latency, throughput, availability requirements]
- **Business Impact**: [What business decisions depend on this data?]

### Operational Requirements
- **Schedule**: [When should this pipeline run? Frequency? Dependencies?]
- **SLA**: [How long can this pipeline take? What happens if it fails?]
- **Data Freshness**: [How current must the output data be?]

---

## Data Flow & Architecture *(mandatory)*

### Data Sources *(include schemas and connection details)*
1. **[Source 1 Name]**: 
   - **Type**: [Database/API/File/Stream]
   - **Connection**: [How to connect - host, credentials, etc.]
   - **Schema**: [Key fields and data types]
   - **Volume**: [Expected data size/row count]
   - **Update Pattern**: [How often does source data change?]

### Data Destinations *(include schemas and requirements)*
1. **[Destination 1 Name]**:
   - **Type**: [Database/File/API/Stream]
   - **Connection**: [Connection details]
   - **Schema**: [Output data structure]
   - **Partitioning**: [How should data be organized?]
   - **Retention**: [How long should data be kept?]

### Transformation Logic *(mandatory)*
```
[Describe the data transformations in business terms]

Example:
1. Extract customer orders from PostgreSQL (last 24 hours)
2. Enrich with customer demographic data from customer API
3. Apply business rules:
   - Filter out test accounts (customer_type != 'test')
   - Calculate customer lifetime value using formula: sum(order_value) * retention_multiplier
   - Categorize customers: Bronze (<$1000), Silver ($1000-$5000), Gold (>$5000)
4. Aggregate daily metrics by customer segment
5. Load to Snowflake analytics warehouse
```

### Data Quality Requirements *(mandatory)*
- **Schema Validation**: [Required fields, data types, constraints]
- **Business Rules**: [Domain-specific validation rules]
- **Data Completeness**: [Missing data tolerance and handling]
- **Data Accuracy**: [Accuracy thresholds and validation methods]
- **Anomaly Detection**: [What constitutes unusual data patterns?]

---

## Pipeline Topology *(mandatory)*

### Task Dependencies
```
[Describe the execution order and dependencies]

Example:
1. extract_orders (no dependencies)
2. extract_customers (no dependencies) 
3. validate_orders (depends on: extract_orders)
4. enrich_customer_data (depends on: extract_customers, validate_orders)
5. calculate_metrics (depends on: enrich_customer_data)
6. load_to_warehouse (depends on: calculate_metrics)
7. send_notifications (depends on: load_to_warehouse)
```

### Parallelization Opportunities
[Which tasks can run in parallel? What are the bottlenecks?]

### Error Handling Strategy
- **Retry Logic**: [Which failures should trigger retries? How many attempts?]
- **Failure Notifications**: [Who gets notified? What information is included?]
- **Data Recovery**: [How to handle partial failures? Rollback strategy?]

---

## Monitoring & Observability *(mandatory)*

### Data Lineage Tracking
[How should data lineage be captured and exposed?]

### Key Metrics
- **Data Metrics**: [Row counts, data freshness, quality scores]
- **Performance Metrics**: [Execution time, resource usage, throughput]
- **Business Metrics**: [Pipeline impact on business KPIs]

### Alerting Requirements
- **Critical Alerts**: [Pipeline failures, data quality issues]
- **Warning Alerts**: [Performance degradation, unusual patterns]
- **Notification Channels**: [Email, Slack, PagerDuty, etc.]

---

## Security & Compliance *(include if handling sensitive data)*

### Data Classification
[What types of data does this pipeline handle? PII, sensitive, public?]

### Access Controls
[Who can access source data? Who can modify the pipeline?]

### Encryption Requirements
[Data at rest, in transit, key management]

### Compliance Requirements
[GDPR, SOX, HIPAA, industry-specific requirements]

---

## Performance & Scaling *(include if high-volume or critical pipeline)*

### Resource Requirements
- **Compute**: [CPU, memory, worker node requirements]
- **Storage**: [Temporary storage needs, disk I/O patterns]
- **Network**: [Bandwidth requirements, connection limits]

### Scalability Constraints
[What are the bottlenecks? How does the pipeline scale with data growth?]

### Optimization Opportunities
[Potential performance improvements, caching strategies, indexing needs]

---

## Testing Strategy *(mandatory)*

### Data Contract Tests
[How to validate input/output schemas and data quality]

### Transformation Logic Tests  
[Unit tests for business logic, edge case handling]

### Integration Tests
[End-to-end pipeline validation with sample data]

### Performance Tests
[Load testing, benchmark scenarios]

---

## Review & Acceptance Checklist
*GATE: Automated checks run during main() execution*

### Content Quality
- [ ] No implementation details (specific operators, libraries, infrastructure)
- [ ] Focused on business requirements and data needs
- [ ] Written for both technical and business stakeholders
- [ ] All mandatory sections completed

### Specification Completeness
- [ ] No [NEEDS CLARIFICATION] markers remain
- [ ] Data sources and destinations clearly specified with schemas
- [ ] Transformation logic is testable and unambiguous
- [ ] Data quality requirements are measurable
- [ ] Error handling strategy is documented
- [ ] Success criteria are defined and observable

### Pipeline Architecture
- [ ] Task dependencies are logical and complete
- [ ] Data flow is coherent from source to destination
- [ ] Security and compliance requirements identified
- [ ] Monitoring and observability plan is comprehensive
- [ ] Performance requirements are realistic and testable

---

## Execution Status
*Updated by main() during processing*

- [ ] User description parsed
- [ ] Business requirements extracted
- [ ] Data sources and destinations identified
- [ ] Transformation logic documented
- [ ] Data quality requirements specified
- [ ] Pipeline topology defined
- [ ] Monitoring requirements captured
- [ ] Review checklist passed

---