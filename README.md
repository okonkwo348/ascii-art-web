# ASCII Art Web

A web-based ASCII Art generator written in **Go** that transforms user input into ASCII art using different banner styles. The project progressively evolves from a simple web application into a fully styled and Dockerized application.

---

# Overview

This project is part of the **Learn2Earn** software engineering curriculum and demonstrates the development of a complete web application through multiple stages.

The application allows users to:

* Enter text through a web interface.
* Select an ASCII art banner.
* Generate ASCII art instantly.
* View the generated output in the browser.
* Run the application inside a Docker container.

---

# Project Evolution

This repository combines three Learn2Earn projects into a single application.

## 1. ASCII Art Web

Implemented:

* HTTP server in Go
* HTML templates
* Form handling
* ASCII art generation
* Static file serving
* Error handling

---

## 2. Stylize

Added:

* Responsive user interface
* CSS styling
* Improved page layout
* Better user experience

---

## 3. Dockerize

Added:

* Docker support
* Optimized Dockerfile
* Docker layer caching
* Multi-stage Docker build
* Lightweight Alpine production image

---

# Features

* Generate ASCII art from user input.
* Support multiple banner styles:

  * Standard
  * Shadow
  * Thinkertoy
* Responsive web interface.
* Styled user experience.
* Dockerized deployment.
* Multi-stage production build.

---

# Project Structure

```text
.
├── banner/
│   ├── standard.txt
│   ├── shadow.txt
│   └── thinkertoy.txt
│
├── handlers/
│
├── logic/
│
├── static/
│   └── css/
│
├── templates/
│
├── Dockerfile
├── go.mod
├── go.sum
├── main.go
└── README.md
```

---

# Technologies

* Go
* HTML5
* CSS3
* Docker

---

# Getting Started

## Clone the Repository

```bash
git clone <repository-url>
cd ascii-art-web
```

---

## Run Locally

```bash
go run .
```

Open your browser:

```text
http://localhost:8080
```

---

# Run with Docker

## Build the Image

```bash
docker build -t ascii-art-web .
```

## Start the Container

```bash
docker run -p 8080:8080 ascii-art-web
```

Visit:

```text
http://localhost:8080
```

---

# Docker Architecture

The project uses a **multi-stage Docker build**.

### Builder Stage

Responsible for:

* Downloading dependencies
* Compiling the Go application
* Producing the executable

### Runtime Stage

Uses a lightweight Alpine Linux image and contains only:

* Application executable
* Templates
* Banner files
* Static assets

This significantly reduces the size of the production image.

---

# Learning Outcomes

Through this project I learned:

* HTTP servers in Go
* Routing and request handling
* HTML templates
* Static file serving
* CSS styling
* Responsive layouts
* Docker fundamentals
* Docker images and containers
* Docker layer caching
* Build time vs. runtime
* Multi-stage Docker builds
* Production image optimization

---

# Future Improvements

* Export generated ASCII art as downloadable files.
* User authentication.
* Session management.
* Additional export formats.
* Improved UI and accessibility.

---

# Author

**Emmy**

Software Engineering Apprentice

Learn2Earn (01 Edu)
