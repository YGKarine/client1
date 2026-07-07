---
applyTo: "**/*"
description: "Project-wide development instructions for the camera monitoring client based on the requirements document."
---

# Camera Monitoring Client Project Instructions

## 1. Project Purpose
This project implements a Qt-based client application for a camera monitoring system.
The client must connect to a server, receive RTSP/H.264 video streaming, send control commands, and present error messages clearly to the user.

## 2. Core Development Principles
- Keep the implementation aligned with the requirements in [docs/requirements.md](../../docs/requirements.md).
- Favor clarity, maintainability, and modularity over unnecessary optimization.
- Prefer simple and testable designs for UI logic, connection handling, and stream processing.
- Handle failures gracefully and show meaningful user-facing messages.

## 3. Architecture Expectations
- Follow a client-server architecture where the client handles UI, command generation, and stream display.
- Separate UI concerns from connection and streaming logic where possible.
- Keep network and streaming code isolated from presentation code.
- Use clear class responsibilities and avoid placing unrelated logic in one component.

## 4. Technology Rules
- Use C++ as the primary implementation language.
- Use Qt for the graphical user interface.
- Use CMake as the build system.
- Use OpenCV for image and video processing tasks when needed.
- Use Google Test for unit testing where practical.
- Use gdb for debugging and validation.

## 5. UI Requirements
- Build a user-friendly Qt interface with controls for connection, stream display, frame rate, resolution, and error feedback.
- Ensure the UI remains responsive even during connection or stream processing.
- Display clear status messages for connection success, disconnection, and errors.
- Avoid blocking the UI thread with long-running network or decoding operations.

## 6. Connection and Streaming Requirements
- Support connect and disconnect operations through the client UI.
- Send control commands such as connection state change and display settings to the server.
- Handle RTSP/H.264 streaming input as a core use case.
- Provide a graceful fallback when stream data is unavailable or invalid.

## 7. Error Handling Rules
- Catch and report connection, decoding, and stream-related errors.
- Show meaningful error messages in the UI instead of failing silently.
- Log errors in a way that helps debugging without exposing sensitive information.
- Ensure the application can recover or shut down safely when an error occurs.

## 8. Build and Environment Rules
- Keep the project buildable on Ubuntu and WSL2 environments.
- Use CMake and standard build practices for cross-platform compatibility where possible.
- Ensure new code can be built with the current development toolchain.
- Avoid adding dependencies that are not required by the project scope.

## 9. Testing Expectations
- Add or update tests for new behavior when feasible.
- Validate connection-related logic, UI state changes, and error handling paths.
- Prefer small, focused unit tests over large integration tests for core logic.

## 10. Documentation Expectations
- Keep the documentation in sync with implementation changes.
- When adding new features, update the relevant requirements or design documentation.
- Use clear naming and comments for non-obvious logic.

## 11. Code Template Guidance
When creating new modules, follow this structure:
- Header file: class/interface declaration
- Source file: implementation details
- Optional tests: matching test file for the module
- Optional UI files: Qt forms or widget classes when the feature is user-facing

## 12. Preferred Implementation Style
- Use descriptive names for classes, methods, and variables.
- Keep functions focused on a single responsibility.
- Avoid deep inheritance where composition is simpler.
- Use const correctness and include guards or modern include conventions consistently.
- Keep code formatted consistently and readable.
