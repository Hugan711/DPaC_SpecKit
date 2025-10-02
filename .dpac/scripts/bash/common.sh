#!/bin/bash
# Common functions for DPaC SpecKit scripts

# Get the next pipeline number by examining existing specs
get_next_pipeline_number() {
    local max_num=0
    local specs_dir="$ROOT_DIR/specs"
    
    if [[ -d "$specs_dir" ]]; then
        for dir in "$specs_dir"/[0-9][0-9][0-9]-*; do
            if [[ -d "$dir" ]]; then
                local num=$(basename "$dir" | cut -d'-' -f1)
                if [[ "$num" =~ ^[0-9]+$ ]] && [[ $num -gt $max_num ]]; then
                    max_num=$num
                fi
            fi
        done
    fi
    
    echo $((max_num + 1))
}

# Check if a file exists and is readable
check_file_exists() {
    local file_path="$1"
    local description="$2"
    
    if [[ -f "$file_path" && -r "$file_path" ]]; then
        echo "  ✓ $description" >&2
        return 0
    else
        echo "  ✗ $description" >&2
        return 1
    fi
}

# Check if a directory exists and has files
check_dir_has_files() {
    local dir_path="$1"
    local description="$2"
    
    if [[ -d "$dir_path" ]] && [[ -n "$(ls -A "$dir_path" 2>/dev/null)" ]]; then
        echo "  ✓ $description" >&2
        return 0
    else
        echo "  ✗ $description" >&2
        return 1
    fi
}

# Get current git branch name
get_current_branch() {
    if command -v git >/dev/null 2>&1 && git rev-parse --git-dir >/dev/null 2>&1; then
        git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "main"
    else
        echo "main"
    fi
}

# Extract pipeline info from current branch
get_pipeline_info_from_branch() {
    local branch_name=$(get_current_branch)
    local pipeline_number=""
    local pipeline_name=""
    
    if [[ "$branch_name" =~ ^([0-9]{3})-(.+)$ ]]; then
        pipeline_number="${BASH_REMATCH[1]}"
        pipeline_name="${BASH_REMATCH[2]}"
    fi
    
    cat << EOF
{
  "CURRENT_BRANCH": "$branch_name",
  "PIPELINE_NUMBER": "$pipeline_number",
  "PIPELINE_NAME": "$pipeline_name",
  "HAS_GIT": $(command -v git >/dev/null 2>&1 && echo "true" || echo "false")
}
EOF
}

# Validate pipeline specification files exist
validate_pipeline_files() {
    local feature_dir="$1"
    local spec_file="$feature_dir/spec.md"
    local plan_file="$feature_dir/plan.md"
    local tasks_file="$feature_dir/tasks.md"
    
    local has_spec=false
    local has_plan=false
    local has_tasks=false
    
    if check_file_exists "$spec_file" "Pipeline specification (spec.md)"; then
        has_spec=true
    fi
    
    if check_file_exists "$plan_file" "Implementation plan (plan.md)"; then
        has_plan=true
    fi
    
    if check_file_exists "$tasks_file" "Task breakdown (tasks.md)"; then
        has_tasks=true
    fi
    
    cat << EOF
{
  "FEATURE_DIR": "$feature_dir",
  "SPEC_FILE": "$spec_file",
  "PLAN_FILE": "$plan_file", 
  "TASKS_FILE": "$tasks_file",
  "HAS_SPEC": $has_spec,
  "HAS_PLAN": $has_plan,
  "HAS_TASKS": $has_tasks
}
EOF
}