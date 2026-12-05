# SyncCode – Real-Time Collaborative Code Editor

SyncCode is a real-time collaborative code editor that allows multiple developers to write and edit code simultaneously from different locations. Changes made by one user are synchronized with other connected users, providing a shared coding environment.

Built using React, Monaco Editor, Node.js, Socket.IO, and Yjs, SyncCode provides a collaborative coding experience with a VS Code-like editor interface. Docker and AWS services are used for containerization and cloud deployment.

## Features

- **Real-Time Collaboration:** Multiple users can work on the same code document simultaneously.
- **Live Synchronization:** Changes are synchronized using Yjs and Socket.IO.
- **Code Editor:** Monaco Editor provides a VS Code-like editing experience.
- **Syntax Highlighting:** Supports syntax highlighting for different programming languages.
- **Shared Workspace:** Users can collaborate within a common coding environment.
- **Containerization:** Docker is used to package the application and its dependencies.
- **Cloud Infrastructure:** AWS ECR and ECS are used for container image management and deployment.

## Tech Stack

| Technology | Purpose |
|---|---|
| React.js | Frontend development |
| Monaco Editor | Code editing interface |
| Node.js | Backend runtime |
| Express.js | Backend API |
| Socket.IO | Real-time communication |
| Yjs | Collaborative document synchronization |
| Docker | Application containerization |
| AWS ECR | Docker image storage |
| AWS ECS | Container deployment |

## System Architecture

SyncCode follows a client-server architecture where multiple users connect to a common backend server.

- **Frontend:** React and Monaco Editor provide the coding interface.
- **Real-Time Layer:** Yjs manages collaborative document changes, while Socket.IO handles communication between connected users.
- **Backend:** Node.js and Express.js handle server-side operations.
- **Containerization:** Docker packages the application into containers.
- **Cloud Deployment:** AWS ECR stores container images, and AWS ECS is used to run containers.

### Architecture Diagram

![Docker AWS Collaborative Editor Architecture](./docs/Docker%20AWS%20Collaborative%20Editor%20Architecture.png)

### Application Screenshots

**Code Editor**

![SyncCode Code Editor](./docs/code%20editor.png)

**Login Page**

![SyncCode Login Page](./docs/login%20page.png)

## Project Structure

```text
SyncCode/
│
├── D-AWS/
│   ├── Backend/
│   └── Frontend/
│
├── docs/
│   ├── Docker AWS Collaborative Editor Architecture.png
│   ├── code editor.png
│   └── login page.png
│
├── .dockerignore
├── .gitignore
├── dockerfile
└── README.md
```

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/rahulpvthost/SyncCode.git
```

### 2. Navigate to the Project

```bash
cd SyncCode
```

### 3. Install Backend Dependencies

```bash
cd D-AWS/Backend
npm install
```

### 4. Start the Backend

```bash
npm run dev
```

### 5. Install Frontend Dependencies

Open another terminal:

```bash
cd D-AWS/Frontend
npm install
```

### 6. Start the Frontend

```bash
npm run dev
```

Open the local URL displayed by Vite in your browser.

## Docker

Docker is used to containerize the application so it can run consistently across different environments.

The Docker workflow includes:

- Creating Dockerfiles.
- Building Docker images.
- Running containers.
- Managing application dependencies.
- Preparing images for cloud deployment.

## AWS Deployment

AWS services are used for container image management and deployment.

### Amazon ECR (Elastic Container Registry)

- Stores Docker images.
- Provides repositories for application images.
- Supports image management and versioning.

### Amazon ECS (Elastic Container Service)

- Runs Docker containers.
- Uses task definitions to configure containers.
- Manages application services and deployments.

## Future Improvements

- User authentication and authorization.
- Private collaborative coding rooms.
- User presence and active participant indicators.
- Shared cursor positions.
- Persistent code storage.
- Code execution in isolated environments.

## Project Status

**Completed**

The real-time collaborative code editor has been developed using React, Monaco Editor, Yjs, and Socket.IO. Docker and AWS ECR/ECS have been used for the containerization and deployment workflow.

## License

This project is available under the MIT License.
