# Function to list processes running on a specific port
node-port() {
  if [ "$#" -eq 0 ]; then
    echo "Usage: node-port <port_number>"
    echo "Example: node-port 3000"
    return 1
  fi
  
  local port=$1
  echo "\033[1;36mProcesses running on port $port:\033[0m"
  
  # Use lsof to find processes using the specified port
  local result=$(lsof -i :$port 2>/dev/null)
  
  if [ -z "$result" ]; then
    echo "\033[1;33mNo processes found running on port $port\033[0m"
  else
    echo "$result"
  fi
}