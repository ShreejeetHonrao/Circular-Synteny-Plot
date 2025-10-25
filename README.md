# React + Genome Synteny Visualization Component

This repository contains a reusable React.js component for visualizing genome synteny data using a **Circular Synteny Plot**. The component is built using **Vite** and leverages **D3.js** for rendering the visualization. The template provides a minimal setup to get React working in Vite with **Hot Module Replacement (HMR)** and some **ESLint** rules.

The component is designed to:
- Fetch genome and synteny data asynchronously using a `dataLoader` function.
- Validate the fetched data using a `validateData` function.
- Process and visualize the validated data with an `analyzeAndVisualizeData` function, rendering a **Circular Synteny Plot**.

---

## Table of Contents

- [Features](#features)
- [Installation](#installation)
- [Usage](#usage)
- [Example Usage](#example-usage)
- [Running the Project with a Bash Script](#running-the-project-with-a-bash-script)
- [Documentation](#documentation)
- [Technical Requirements](#technical-requirements)

---

## Features

- **Asynchronous Data Loading:**  
  The component accepts a `dataLoader` prop, which must be an asynchronous function returning genome and synteny data.

- **Data Validation:**  
  An asynchronous `validateData` function ensures the fetched data meets the required format.

- **Data Analysis and Visualization:**  
  An asynchronous `analyzeAndVisualizeData` function processes the validated data and returns a **Circular Synteny Plot** rendered using D3.js.

- **Progress Spinner and Error Handling:**  
  While data is loading, a **Material UI spinner** is displayed. In case of errors, a comprehensive error message is shown using Material UI’s **Alert** component, and an informative error is logged to the console.

---

## Installation

### Prerequisites

- [Node.js](https://nodejs.org/) (LTS version recommended)
- [npm](https://www.npmjs.com/) or [Yarn](https://yarnpkg.com/)
- [Git](https://git-scm.com/)

### Important Note

The error **`crypto$2.getRandomValues is not a function`** usually occurs when Vite is unable to access the `crypto` module properly. This often happens if you are running an outdated or incorrect version of Node.js.

To avoid this issue:
- Ensure you are using **Node.js version 18 or higher**.
- If you encounter this error, upgrade your Node.js version and reinstall the dependencies.

You can check your Node.js version by running:
```bash
node -v
```

If your Node.js version is outdated, you can upgrade it using a version manager like [nvm](https://github.com/nvm-sh/nvm):
```bash
nvm install 18
nvm use 18
```

---

## Usage

### Clone the Repository

1. Open a terminal and clone the repository:

   ```bash
   git clone https://gitlab.rlp.net/shreejeet.honrao/circular-synteny-plot.git
   cd circular-synteny-plot
   ```

2. Install dependencies:

   ```bash
   npm install
   ```

3. Start the development server:

   ```bash
   npm run dev
   ```

4. Open your browser and navigate to the provided URL (e.g., `http://localhost:5173`).

---

## Example Usage

Here’s an example of how to use the `CircularSyntenyPlot` component in your React application:

### Step 1: Import the Component and Utilities

```jsx
import React from "react";
import CircularSyntenyPlot from "./components/CircularSyntenyPlot";
import { analyzeAndVisualizeData } from "./utils/visualization";
```

### Step 2: Define the Data Loading Function

Create an asynchronous function to fetch or generate genome and synteny data. This function will be passed to the `dataLoader` prop.

```jsx
const fetchData = async () => {
  return new Promise((resolve) => {
    setTimeout(() => {
      const sampleData = {
        genomes: [
          { id: "genome1", chromosomes: ["A", "B", "C"] },
          { id: "genome2", chromosomes: ["X", "Y", "Z"] },
        ],
        syntenic_regions: [
          {
            source: { genome: "genome1", chromosome: "A", start: 1000, end: 5000 },
            target: { genome: "genome2", chromosome: "X", start: 2000, end: 6000 },
          },
          {
            source: { genome: "genome1", chromosome: "B", start: 5000, end: 10000 },
            target: { genome: "genome2", chromosome: "Y", start: 7000, end: 12000 },
          },
        ],
      };
      resolve(sampleData);
    }, 2000); // Simulate a delay of 2 seconds for data loading
  });
};
```

### Step 3: Define the Data Validation Function

Create an asynchronous function to validate the fetched data. This function will be passed to the `validateData` prop.

```jsx
const validateData = async (data) => {
  if (!data || typeof data !== "object") {
    console.error("Data is not an object.");
    return false;
  }
  if (!Array.isArray(data.genomes) || !Array.isArray(data.syntenic_regions)) {
    console.error("Data is missing required fields.");
    return false;
  }
  return true;
};
```

### Step 4: Use the Component in Your App

Pass the functions as props to the `CircularSyntenyPlot` component.

```jsx
function App() {
  return (
    <div className="container">
      <h1>Genome Synteny Visualization</h1>
      <CircularSyntenyPlot
        dataLoader="fetchData"  // Pass the name of the async function as a string.
        validateData={validateData}
        analyzeAndVisualizeData={analyzeAndVisualizeData}
      />
    </div>
  );
}

export default App;
```

---

## Running the Project with a Bash Script

To simplify the setup and execution of the project, you can use the provided Bash script (`setup_project_component.sh`). This script automates the process of cloning the repository, installing dependencies, and starting the development server.

### Steps to Run the Project Using the Bash Script

1. **Download the Script**  
   Ensure the `setup_project_component.sh` file is saved in your desired directory.

2. **Make the Script Executable**  
   Run the following command to make the script executable:

   ```bash
   chmod +x setup_project_component.sh
   ```

3. **Run the Script**  
   Execute the script:

   ```bash
   ./setup_project_component.sh
   ```

   If the script requires `sudo` privileges (e.g., for installing Node.js and npm), run it with `sudo`:

   ```bash
   sudo ./setup_project_component.sh
   ```

4. **Follow the Script Output**  
   The script will:
   - Clone the repository.
   - Install Node.js and npm (if not already installed).
   - Install project dependencies using `npm install`.
   - Start the development server using `npm run dev`.

5. **Access the Development Server**  
   Once the script successfully starts the development server, it will output a URL (e.g., `http://localhost:5173`). Open this URL in your browser to access the application.

---

## Documentation

The component is fully documented using **JSDoc** standards. Below is an overview of the key functions and their usage:

### `CircularSyntenyPlot`

A reusable React component for visualizing genome synteny data using a circular chord diagram.

#### Props

- **`dataLoader`**:  
  An asynchronous function that returns the genome and synteny data to be analyzed.  
  **Type:** `() => Promise<Object>`  

- **`validateData`**:  
  An asynchronous function that validates the fetched data.  
  **Type:** `(data: Object) => Promise<boolean>`  

- **`analyzeAndVisualizeData`**:  
  An asynchronous function that processes and visualizes the validated data.  
  **Type:** `(data: Object) => Promise<{ matrix: number[][], labels: string[] }>`  

---

## Project Structure

Below is the structure of the project:

```
data-analysis-and-visualization-react-component/
├── node_modules/                  # Node.js dependencies
├── public/                        # Static assets (e.g., images, fonts)
├── src/                           # Source code
│   ├── assets/                    # Additional assets (e.g., icons, styles)
│   ├── components/                # React components
│   │   └── CircularSyntenyPlot.jsx # Main visualization component
│   ├── utils/                     # Utility functions
│   │   └── visualization.js       # Data analysis and transformation logic
│   ├── App.css                    # Styles for the App component
│   ├── App.jsx                    # Main application component
│   ├── index.css                  # Global styles
│   ├── main.jsx                   # Entry point for the React application
├── .gitignore                     # Specifies files to ignore in Git
├── eslint.config.js               # ESLint configuration
├── index.html                     # HTML template for the application
├── package-lock.json              # Lock file for npm dependencies
├── package.json                   # Project metadata and dependencies
├── README.md                      # Project documentation
├── setup_project_component.sh     # Bash script for setting up the project
└── vite.config.js                 # Vite configuration
```

---

### Explanation of Key Files and Directories

- **`src/components/CircularSyntenyPlot.jsx`**:  
  The main React component responsible for visualizing genome synteny data using a circular chord diagram.

- **`src/utils/visualization.js`**:  
  Contains the `analyzeAndVisualizeData` function, which processes the raw data into a format suitable for visualization.

- **`src/App.jsx`**:  
  The main application component that integrates the `CircularSyntenyPlot` component and passes the required props (`dataLoader`, `validateData`, and `analyzeAndVisualizeData`).

- **`setup_project_component.sh`**:  
  A Bash script that automates the setup and execution of the project.

- **`vite.config.js`**:  
  Configuration file for Vite, the build tool used in this project.

---

## Technical Requirements

- The component is executable and usable on a current **GNU/Linux** system.
- All command-line instructions are provided for a typical **GNU/Linux terminal (BASH)**.
- The example usage is fully documented and can be started as described in the [Running the Project with a Bash Script](#running-the-project-with-a-bash-script) section.