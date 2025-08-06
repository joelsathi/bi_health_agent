# Healthcare Agent

A secure AI-powered healthcare assistant built with Ballerina that helps healthcare professionals retrieve patient data through FHIR (Fast Healthcare Interoperability Resources) systems. This agent is designed with strict ethical boundaries - it only retrieves and presents data without providing medical advice or interpretations.

## Features

- **Secure Data Retrieval**: Connects to FHIR systems via MCP (Model Context Protocol) to fetch patient information
- **AI-Powered Interface**: Uses OpenAI's ChatGPT-4o model for natural language processing
- **Ethical Boundaries**: Strictly prohibits medical advice, diagnoses, or clinical interpretations
- **Session Management**: Maintains conversation context with configurable memory window
- **RESTful API**: Provides HTTP endpoints for chat interactions and system initialization
- **Authentication**: Token-based authentication for secure access to healthcare data

## Architecture

The healthcare agent consists of several key components:

- **AI Agent**: Core intelligent agent with healthcare-specific system prompts
- **Memory Management**: 20-message window for maintaining conversation context
- **FHIR Integration**: MCP toolkit for secure healthcare data access
- **HTTP Service**: RESTful endpoints for client interactions

## Prerequisites

- Ballerina Swan Lake (latest version)
- OpenAI API access and API key
- FHIR MCP server URL
- Valid healthcare system access token

## Configuration

Create a `Config.toml` file in your project root with the following configuration:

```toml
FHIR_MCP_URL = "your-fhir-mcp-server-url"
openAiApiKey = "your-openai-api-key"
```

## Installation & Setup

1. Clone or download the project
2. Configure the `Config.toml` file with your credentials
3. Install dependencies:
   ```bash
   bal build
   ```
4. Run the service:
   ```bash
   bal run
   ```

The service will start on the default HTTP port (usually 9090).

## API Endpoints

### Initialize Agent
```http
POST /healthcareAgent/initialize
Content-Type: application/json

{
    "access_token": "your-healthcare-system-access-token"
}
```

**Response**: `"Initialized successfully"`

### Chat with Agent
```http
POST /healthcareAgent/chat
Content-Type: application/json

{
    "message": "Can you retrieve patient John Doe's latest lab results?",
    "sessionId": "unique-session-identifier"
}
```

**Response**:
```json
{
    "message": "Based on the patient record, here are the latest lab results for John Doe: [retrieved data]"
}
```

### Health Check
```http
GET /healthcareAgent/health
```

**Response**: `"Healthcare Agent is running"`

## Usage Examples

### 1. Initialize the Agent
```bash
curl -X POST http://localhost:9090/healthcareAgent/initialize \
  -H "Content-Type: application/json" \
  -d '{"access_token": "your-token-here"}'
```

### 2. Query Patient Data
```bash
curl -X POST http://localhost:9090/healthcareAgent/chat \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Show me the medication list for patient ID 12345",
    "sessionId": "session-001"
  }'
```

### 3. Check Service Status
```bash
curl http://localhost:9090/healthcareAgent/health
```

## Important Ethical Guidelines

### What the Agent WILL Do:
- Retrieve patient data from FHIR systems
- Present information clearly and factually
- Maintain patient confidentiality
- Ask for clarification when queries are unclear

### What the Agent WILL NOT Do:
- Provide medical advice or recommendations
- Offer diagnoses or clinical interpretations
- Make treatment suggestions
- Infer information not present in the data

### Sample Agent Responses:
- **Data Request**: "Based on the patient record, the latest vital signs are: Blood pressure 120/80, Heart rate 72 bpm, Temperature 98.6°F"
- **Medical Advice Request**: "As an AI, I can only retrieve data. I cannot provide medical interpretations. Please consult a healthcare professional."
- **Missing Data**: "That information was not found in the patient's record."

## Development

### Project Structure
```
healthcare_agent/
├── agents.bal          # AI agent creation and configuration
├── config.bal          # Configuration variables
├── connections.bal     # External service connections
├── data_mappings.bal   # Data transformation utilities
├── functions.bal       # Utility functions
├── main.bal           # HTTP service and endpoints
├── types.bal          # Type definitions
└── Config.toml        # Configuration file
```
