# Contributing to DPaC SpecKit

Thank you for your interest in contributing to the Data Pipeline as Code Specification Kit! This project aims to bring specification-driven development to data engineering, and we welcome contributions from the community.

## How to Contribute

### Prerequisites

1. **Python 3.11+** - Required for running the CLI and development tools
2. **Apache Airflow 2.7+** - For testing generated pipeline code
3. **Git** - For version control and branch management
4. **AI Coding Assistant** - Claude, Cursor, GitHub Copilot, etc. for testing spec-driven workflows

### Development Setup

1. **Fork and Clone**
   ```bash
   git clone https://github.com/YOUR_USERNAME/DPaC_SpecKit.git
   cd DPaC_SpecKit
   ```

2. **Install Development Dependencies**
   ```bash
   pip install -e ".[dev,airflow]"
   ```

3. **Initialize a Test Project**
   ```bash
   python src/dpac_cli/__init__.py init test-project
   cd test-project
   ```

4. **Test the Framework**
   ```bash
   # Test basic CLI functionality
   python ../src/dpac_cli/__init__.py check
   
   # Test specification workflow (requires AI assistant)
   /specify Build a simple ETL pipeline for testing
   /plan Use basic Python and Airflow components
   /tasks
   ```

## Types of Contributions

### 1. Framework Enhancements

**Template Improvements**
- Enhance specification templates with better guidance
- Add new pipeline patterns (streaming, real-time, ML pipelines)
- Improve constitutional principles for data governance

**CLI Features**
- Add new commands for pipeline management
- Improve error handling and user experience
- Enhance script automation and validation

**Code Generation**
- Add support for new Airflow operators
- Implement additional data quality frameworks
- Create templates for different deployment patterns

### 2. Documentation

**User Guides**
- Pipeline specification best practices
- Implementation pattern documentation
- Troubleshooting guides and FAQs

**Developer Documentation**
- Template customization guides
- Adding new command templates
- Extending the constitutional framework

**Examples**
- Real-world pipeline specifications
- Industry-specific use cases
- Integration with popular data tools

### 3. Testing and Quality

**Test Coverage**
- Unit tests for CLI functionality
- Integration tests for generated code
- End-to-end workflow validation

**Quality Assurance**
- Generated code quality validation
- Specification completeness checking
- Performance benchmarking

## Development Workflow

### 1. Specification-Driven Development

We practice what we preach! Major features should follow the DPaC process:

1. **Create Feature Specification**
   ```bash
   /specify Add support for streaming data pipelines with Kafka integration
   ```

2. **Develop Implementation Plan**
   ```bash
   /plan Extend existing templates with streaming-specific sections and Kafka operator patterns
   ```

3. **Break Down into Tasks**
   ```bash
   /tasks
   ```

4. **Implement Following Constitutional Principles**
   - Follow the data pipeline constitution
   - Ensure backward compatibility
   - Include comprehensive testing
   - Document all changes

### 2. Template Development

When working on templates:

1. **Test with AI Assistants**: Ensure templates work well with different AI coding agents
2. **Follow Constitutional Principles**: Templates must enforce the constitutional framework
3. **Include Examples**: Provide clear examples and guidance
4. **Validate Generated Code**: Test that templates produce working Airflow code

### 3. CLI Development

When working on CLI features:

1. **Maintain Cross-Platform Compatibility**: Support both bash and PowerShell scripts
2. **Follow Typer Conventions**: Use consistent CLI patterns and help text
3. **Include Comprehensive Error Handling**: Provide clear, actionable error messages
4. **Test with Different Project States**: Ensure commands work at various project stages

## Contribution Guidelines

### Code Quality

- **Follow PEP 8**: Use black and ruff for code formatting
- **Type Hints**: Include type annotations for all functions
- **Docstrings**: Document all public functions and classes
- **Error Handling**: Provide clear error messages with actionable guidance

### Testing Requirements

- **Unit Tests**: Test individual functions and components
- **Integration Tests**: Test CLI commands and workflow automation
- **AI Assistant Tests**: Verify templates work with different AI agents
- **Generated Code Tests**: Validate that generated Airflow code is functional

### Documentation Standards

- **Clear Examples**: Include practical, working examples
- **Step-by-Step Guidance**: Provide detailed instructions for complex processes
- **Constitutional Compliance**: Document how features align with framework principles
- **Real-World Context**: Explain when and why to use different features

## Submitting Changes

### Pull Request Process

1. **Create Feature Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Make Changes Following Guidelines**
   - Write code following quality standards
   - Include comprehensive tests
   - Update documentation as needed

3. **Test Thoroughly**
   ```bash
   # Run unit tests
   pytest tests/
   
   # Test CLI functionality
   python src/dpac_cli/__init__.py check
   
   # Test spec-driven workflow
   # (Create test project and run /specify, /plan, /tasks)
   ```

4. **Submit Pull Request**
   - Clear title and description
   - Reference related issues
   - Include testing instructions
   - Document any breaking changes

### Review Process

- **Code Review**: Focus on functionality, quality, and adherence to principles
- **AI Assistant Testing**: Verify templates work with multiple AI agents
- **Documentation Review**: Ensure clear, accurate documentation
- **Constitutional Compliance**: Confirm changes align with framework principles

## Community Guidelines

### Communication

- **Be Respectful**: Maintain professional, constructive communication
- **Be Specific**: Provide detailed information when reporting issues
- **Be Patient**: Allow time for review and discussion of complex changes
- **Be Collaborative**: Work together to find the best solutions

### Issue Reporting

- **Search First**: Check existing issues before creating new ones
- **Provide Context**: Include relevant details about your environment
- **Include Examples**: Share specifications, generated code, or error messages
- **Suggest Solutions**: Propose potential fixes or improvements when possible

## Getting Help

- **GitHub Issues**: For bugs, feature requests, and technical discussions
- **Documentation**: Check existing docs for guidance and examples
- **Examples**: Review example pipelines for patterns and best practices
- **Community**: Engage with other contributors through issues and discussions

## Recognition

We value all contributions to the project:

- **Code Contributors**: Listed in CONTRIBUTORS.md
- **Documentation Contributors**: Recognized in documentation credits
- **Community Contributors**: Acknowledged for issue reporting, discussions, and support

---

**Thank you for contributing to DPaC SpecKit!** Your efforts help make data pipeline development more reliable, maintainable, and efficient for teams everywhere.