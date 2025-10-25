#!/bin/bash

# Define the repository URL, branch, and directory name
REPO_URL="https://gitlab.rlp.net/shreejeet.honrao/circular-synteny-plot.git"
BRANCH="main"
PROJECT_DIR="circular-synteny-plot"

# Check if the project directory already exists
if [ -d "$PROJECT_DIR" ]; then
    echo "Directory '$PROJECT_DIR' already exists. Skipping cloning."
else
    # Clone the repository and switch to the specified branch
    echo "Cloning the repository and checking out the '$BRANCH' branch..."
    git clone --branch "$BRANCH" "$REPO_URL" "$PROJECT_DIR"

    # Check if the clone was successful
    if [ $? -ne 0 ]; then
        echo "Failed to clone the repository. Please check the URL, branch name, and your internet connection."
        exit 1
    fi
fi

# Navigate to the project directory
echo "Navigating to the project directory..."
cd "$PROJECT_DIR"

# Function to install Node.js and npm
install_nodejs_and_npm() {
    echo "Installing Node.js and npm..."
    if command -v apt-get &> /dev/null; then
        # For Debian/Ubuntu-based systems
        sudo apt-get update
        sudo apt-get install -y nodejs npm
    elif command -v yum &> /dev/null; then
        # For CentOS/RHEL-based systems
        sudo yum install -y nodejs npm
    elif command -v brew &> /dev/null; then
        # For macOS (if Homebrew is installed)
        brew install node
    else
        echo "Unsupported package manager. Please install Node.js and npm manually."
        exit 1
    fi

    # Verify installation
    if ! command -v node &> /dev/null || ! command -v npm &> /dev/null; then
        echo "Failed to install Node.js and npm. Please install them manually."
        exit 1
    fi

    echo "Node.js and npm installed successfully."
    echo "Node.js version: $(node -v)"
    echo "npm version: $(npm -v)"
}

# Check if Node.js and npm are installed
if ! command -v node &> /dev/null || ! command -v npm &> /dev/null; then
    echo "Node.js and/or npm are not installed."
    install_nodejs_and_npm
fi

# Ensure Node.js and npm versions are 18 or above
NODE_VERSION=$(node -v | sed 's/v//')
NPM_VERSION=$(npm -v | cut -d. -f1)
REQUIRED_VERSION=18
if (( ${NODE_VERSION%%.*} < REQUIRED_VERSION )); then
    echo "Node.js version 18 or higher is required. Installing Node.js 18..."
    install_nodejs_and_npm
    nvm use 18
fi

if (( NPM_VERSION < REQUIRED_VERSION )); then
    echo "npm version 18 or higher is required. Installing npm 18..."
    npm install -g npm@18
fi

# Ensure the correct Node.js version is being used
echo "Using Node.js version: $(node -v)"
nvm use 18

# Install project dependencies
echo "Installing project dependencies..."
npm install --verbose

# Check if the installation was successful
if [ $? -ne 0 ]; then
    echo "Failed to install dependencies. Please check the error messages above."
    exit 1
fi

# Check if the 'dev' script exists in package.json
if ! grep -q '"dev":' package.json; then
    echo "The 'dev' script is not defined in package.json. Please check the project configuration."
    exit 1
fi

# Start the development server
echo "Starting the development server..."
npm run dev

# Check if the server started successfully
if [ $? -ne 0 ]; then
    echo "Failed to start the development server. Please upgrade your npm to 18 or above as the crypto$2.getRandomValues needs Vite and it is unable to access the crypto module properly, often due to running an outdated or incorrect Node.js version." 
    exit 1
fi
