# Zephyr Environment Helper Functions

# Shared function to avoid duplication
__ze_run() {
    local env_name=$1
    shift
    
    # Build environment variables array (compatible with both Mac and Linux)
    declare -a env_vars
    
    # Add common variables used by all environments
    env_vars+=("WITH_ZE=true")
    env_vars+=("USE_ZEPHYR_DEPLOY=true")
    
    # Add environment-specific variables
    while [[ "$1" != "--" ]]; do
        env_vars+=("$1")
        shift
    done
    shift  # Skip the '--' delimiter
    
    # Print environment header with consistent styling
    echo -e "\033[1;36mEnvironment (${env_name}):\033[0m"
    
    # Display environment variables - compatible approach
    local var
    for var in "${env_vars[@]}"; do
        local var_name="${var%%=*}"
        local var_value="${var#*=}"
        echo -e " \033[1;33m${var_name}\033[0m=${var_value}"
    done
    
    # Print command being executed
    echo -e "\n\033[1;36mCommand:\033[0m"
    echo -e " $*"
    
    # Execute with env - works on both Mac and Linux
    # Construct the command string with environment variables
    local cmd=""
    for var in "${env_vars[@]}"; do
        cmd="${cmd}${var} "
    done
    cmd="${cmd}$*"
    
    # Use eval with carefully constructed command
    eval $cmd
}

# Staging environment
ze_staging() {
    __ze_run "Staging" \
        "ZE_API_GATE=https://zeapi.zephyrcloudapp.xyz" \
        "ZE_API=https://zephyr-api-prerelease-1a6b535d0499.herokuapp.com" \
        -- "$@"
}

# Development environment
ze_dev() {
    __ze_run "Dev" \
        "ZE_API_GATE=https://zeapi.zephyrcloudapp.dev" \
        "ZE_API=https://api-dev.zephyr-cloud.io" \
        -- "$@"
}

# PR Preview environment
ze_preview() {
    local prnumber=${1:-99999}
    shift
    
    __ze_run "PR Preview" \
        "ZE_IS_PREVIEW=true" \
        "ZE_API_GATE=https://zeapi.zephyrcloudapp.dev" \
        "ZE_API=https://api-zephyr-ci-pr-${prnumber}.herokuapp.com" \
        -- "$@"
}

# Local development environment
ze_local() {
    __ze_run "Local" \
        "ZE_API_GATE=http://zeapi.zephyr.local" \
        "ZE_API=http://localhost:3333" \
        -- "$@"
}

