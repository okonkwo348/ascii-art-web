# ASCII Art Web

A web-based ASCII Art generator built in Go that converts user input into ASCII art using multiple banner styles.

This project started as the **ASCII Art Web** project and was progressively extended with responsive styling, Docker containerization, and file export functionality.

It demonstrates backend web development using only the Go standard library while following good software engineering practices such as separation of concerns, reusable business logic, and clean project organization.

---

# Features

## ASCII Art Generation

* Convert text into ASCII art.
* Supports multiple banner styles:

  * Standard
  * Shadow
  * Thinkertoy
* Handles multiline input.
* Validates printable ASCII characters.

---

## Web Interface

* Responsive HTML/CSS interface.
* Clean and user-friendly layout.
* Error pages for:

  * 400 Bad Request
  * 404 Not Found
  * 405 Method Not Allowed
  * 500 Internal Server Error

---

## Export

* Download generated ASCII art as a `.txt` file.
* Uses proper HTTP response headers:

  * `Content-Type`
  * `Content-Disposition`
  * `Content-Length`

---

## Docker Support

The application can be built and executed inside Docker using a multi-stage build.

Benefits include:

* Small final image
* Faster deployment
* Consistent runtime environment
* No Go installation required on the host machine

---

# Technologies

* Go
* HTML5
* CSS3
* Docker
* Go HTML Templates
* HTTP
* Standard Go Packages Only

---

# Project Structure

```text
.
├── banner/
├── handler/
├── logic/
├── static/
│   └── css/
├── templates/
├── Dockerfile
├── go.mod
├── go.sum
├── main.go
└── README.md
```

---

# Architecture

```text
Browser
    │
HTTP Request
    │
    ▼
Handlers
    │
    ▼
Business Logic
    │
    ▼
ASCII Generator
    │
    ▼
HTTP Response
```

For file export:

```text
Browser
    │
GET /export
    │
    ▼
ExportHandler
    │
prepareASCII()
    │
Generate ASCII
    │
Set HTTP Headers
    │
Write Response
    │
Browser downloads ascii-art.txt
```

---

# Running Locally

Clone the repository:

```bash
git clone <repository-url>
cd ascii-art-web
```

Run the application:

```bash
go run .
```

Open:

```
http://localhost:8080
```

---

# Running with Docker

Build the image:

```bash
docker build -t ascii-art-web .
```

Run the container:

```bash
docker run -p 8080:8080 ascii-art-web
```

Visit:

```
http://localhost:8080
```

---

# Engineering Concepts Demonstrated

This project demonstrates:

* HTTP servers
* Request and response lifecycle
* HTML templates
* Static file serving
* Form handling
* Query parameters
* HTTP headers
* File downloads
* Error handling
* Separation of concerns
* Reusable business logic
* Docker multi-stage builds

---

# Lessons Learned

Through this project I learned:

* How web servers process requests.
* How browsers interpret HTTP headers.
* How to separate HTTP concerns from business logic.
* How to design reusable helper functions.
* How to containerize Go applications using Docker.
* Why refactoring is an essential part of software development.

---

# Future Improvements

* Export in additional formats (PDF, PNG).
* Dark mode.
* Search history.
* Copy ASCII art to clipboard.
* Additional banner styles.

---

# Author

**Emmy**

Backend Developer

Built as part of the Learn2Earn (01 Edu) curriculum.
