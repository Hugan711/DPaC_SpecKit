# DPaC SpecKit - Quick Start Guide

This guide will help you get started with Data Pipeline as Code Specification-Driven Development using DPaC SpecKit.

## The 5-Step Process

### 1. Initialize Your Project

Create a new DPaC project:

```bash
uvx --from . dpac init my-data-pipeline
cd my-data-pipeline
```

Or initialize in an existing directory:
```bash
uvx --from . dpac init .
```

### 2. Define Pipeline Principles (Optional)

Use the `/constitution` command to establish your data pipeline development standards:

```bash
/constitution We need to enforce data quality validation at every transformation step, use Apache Airflow with standardized operators, and ensure all pipelines have comprehensive monitoring and alerting.
```

### 3. Create Pipeline Specification

Use the `/specify` command to describe your data pipeline requirements. Focus on the **business process** and **data flow**, not the technical implementation:

```bash
/specify Build a daily customer analytics pipeline that extracts order data from our PostgreSQL database, joins it with customer events from Kafka, applies customer segmentation rules, validates data quality, and loads the results to Snowflake for our analytics team. The pipeline should run every morning at 6 AM and complete within 2 hours.
```

### 4. Create Implementation Plan

Use the `/plan` command to define your technical architecture and technology choices:

```bash
/plan Use Apache Airflow with Python operators, pandas for data transformations, Great Expectations for data quality validation, and native connectors for PostgreSQL, Kafka, and Snowflake. Deploy on Kubernetes with auto-scaling enabled.
```

### 5. Generate Task Breakdown

Use the `/tasks` command to create actionable development tasks:

```bash
/tasks
```

### 6. Implement the Pipeline

Use the `/implement` command to generate production-ready Airflow code:

```bash
/implement
```

## Example: Customer Analytics Pipeline

Let's walk through building a complete customer analytics pipeline:

### Step 1: Project Setup
```bash
uvx --from . dpac init customer-analytics
cd customer-analytics
```

### Step 2: Pipeline Specification
```bash
/specify Create a customer lifetime value (CLV) calculation pipeline that runs daily. Extract customer data from our CRM database, order history from the orders database, and behavioral events from our event streaming platform. Apply our proprietary CLV algorithm, validate that all customers have valid CLV scores, and load results to our data warehouse. The marketing team needs this data by 8 AM for their daily campaigns.
```

This creates:
- A new branch `001-customer-lifetime-value-calculation`
- Pipeline specification at `specs/001-customer-lifetime-value-calculation/spec.md`

### Step 3: Technical Planning
```bash
/plan Use Airflow with PythonOperators for the CLV algorithm, PostgreSQL hooks for database connections, Kafka consumer for event data, dbt for data transformations in the warehouse, and Great Expectations for data validation. Deploy using Docker Compose for development and Kubernetes for production.
```

This creates:
- Implementation plan at `specs/001-customer-lifetime-value-calculation/plan.md`
- Technology architecture decisions
- Phase-by-phase implementation approach

### Step 4: Task Breakdown
```bash
/tasks
```

This creates:
- Detailed task list at `specs/001-customer-lifetime-value-calculation/tasks.md`
- Tasks organized by implementation phase
- Clear acceptance criteria and dependencies

### Step 5: Code Generation
```bash
/implement
```

This generates:
- Airflow DAG file: `generated/dags/customer_clv_daily_dag.py`
- Data contracts: `generated/contracts/customer_clv_schemas.py`
- Data quality tests: `generated/tests/test_customer_clv_quality.py`
- Configuration files: `generated/config/customer_clv_config.yaml`

## Key Principles

### Specification-Driven Development
- **Start with business requirements**: What problem are you solving?
- **Define data contracts**: Input schemas, output schemas, transformation logic
- **Specify quality requirements**: Validation rules, monitoring needs, SLAs
- **Then implement**: Generate code from comprehensive specifications

### Data Pipeline Focus Areas
- **Business Process**: Clear understanding of the business value
- **Data Flow**: Source → Transform → Destination with schemas
- **Quality Gates**: Validation at every transformation step
- **Observability**: Monitoring, alerting, and lineage tracking
- **Operational Excellence**: Error handling, recovery, performance

### Architecture Patterns
- **Simple Pipelines**: Direct Airflow DAG generation (≤15 tasks)
- **Complex Workflows**: Reusable library components + composition DAGs
- **Enterprise Scale**: Shared libraries, data contracts, governance integration

## Next Steps

- Read the [Pipeline Specification Guide](specification-guide.md) for detailed specification writing
- Explore [Implementation Patterns](implementation-patterns.md) for common pipeline architectures
- Learn about [Data Governance](data-governance.md) integration
- Check out [Airflow Integration](airflow-integration.md) best practices

## Getting Help

- Review the generated specifications and plans to understand the framework
- Check the `.dpac/memory/constitution.md` for your project's principles
- Examine example pipelines in the `examples/` directory
- Open issues on the GitHub repository for bugs or feature requests

---

*Remember: The specification is the source of truth. Code is generated to serve the specification, not the other way around.*