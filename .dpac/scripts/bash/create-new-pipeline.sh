#!/bin/bash
# Create new pipeline specification branch and initialize files

set -euo pipefail

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Source common functions
source "$SCRIPT_DIR/common.sh"

# Parse arguments
ARGS_JSON="${1:-}"
if [[ -z "$ARGS_JSON" ]]; then
    echo "Error: No arguments provided" >&2
    exit 1
fi

# Extract pipeline description from JSON args
# For now, we'll use a simple approach - in a real implementation, 
# this would parse the JSON properly
PIPELINE_DESC="$ARGS_JSON"

# Generate pipeline name and branch
PIPELINE_NAME=$(echo "$PIPELINE_DESC" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/_/g' | sed 's/__*/_/g' | sed 's/^_\|_$//g' | cut -c1-50)

# Get next pipeline number
NEXT_NUM=$(get_next_pipeline_number)
BRANCH_NAME="$(printf "%03d" $NEXT_NUM)-${PIPELINE_NAME}"
FEATURE_DIR="$ROOT_DIR/specs/$BRANCH_NAME"
SPEC_FILE="$FEATURE_DIR/spec.md"

# Create branch if git is available
if command -v git >/dev/null 2>&1; then
    if git rev-parse --git-dir >/dev/null 2>&1; then
        # We're in a git repository
        git checkout -b "$BRANCH_NAME" 2>/dev/null || {
            # Branch might already exist, try to check it out
            git checkout "$BRANCH_NAME" 2>/dev/null || {
                echo "Warning: Could not create or checkout branch $BRANCH_NAME" >&2
            }
        }
    fi
fi

# Create feature directory
mkdir -p "$FEATURE_DIR"
mkdir -p "$FEATURE_DIR/contracts"
mkdir -p "$FEATURE_DIR/tests"

# Initialize spec file with basic structure
cat > "$SPEC_FILE" << EOF
# Data Pipeline Specification: $PIPELINE_NAME

**Pipeline Branch**: \`$BRANCH_NAME\`  
**Created**: $(date +%Y-%m-%d)  
**Status**: Draft  
**Input**: User description: "$PIPELINE_DESC"

## Business Process & Requirements *(mandatory)*

[TO BE FILLED BY AI AGENT BASED ON USER DESCRIPTION]

## Data Flow & Architecture *(mandatory)*

[TO BE FILLED BY AI AGENT BASED ON USER DESCRIPTION]

## Pipeline Topology *(mandatory)*

[TO BE FILLED BY AI AGENT BASED ON USER DESCRIPTION]

## Monitoring & Observability *(mandatory)*

[TO BE FILLED BY AI AGENT BASED ON USER DESCRIPTION]

## Testing Strategy *(mandatory)*

[TO BE FILLED BY AI AGENT BASED ON USER DESCRIPTION]

---

*This specification will be completed by the AI agent using the pipeline-spec-template.md*
EOF

# Output JSON result
cat << EOF
{
  "BRANCH_NAME": "$BRANCH_NAME",
  "FEATURE_DIR": "$FEATURE_DIR",
  "SPEC_FILE": "$SPEC_FILE",
  "PIPELINE_NAME": "$PIPELINE_NAME",
  "NEXT_NUMBER": $NEXT_NUM
}
EOF