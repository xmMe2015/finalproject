# Decoupled Polyglot Network Analyzer

This project is a simple, polyglot application that demonstrates a decoupled architecture for network analysis. It captures DNS queries using a Python backend, parses them with a separate Perl service, and displays the results on a web-based frontend.

## Components

The application is composed of three main parts:

1.  **Python Data Capture (`app.py`)**: A Flask-based web server that uses the `scapy` library to sniff the network for DNS queries. It exposes a simple API endpoint (`/analyze`) that, when called, captures packets for a few seconds and returns the raw list of captured DNS query names.

2.  **Perl Parsing Service (`parser_app.pl`)**: A Mojolicious-based web service that provides a `/parse` endpoint. It accepts a JSON payload containing the list of captured DNS queries, uses a regular expression to extract valid domain names, and returns the cleaned list.

3.  **JavaScript Frontend (`index.html`)**: A single HTML page that serves as the user interface. It contains JavaScript that orchestrates the analysis process:
    *   First, it calls the Python `/analyze` service to get the raw network data.
    *   Second, it sends that data to the Perl `/parse` service.
    *   Finally, it displays the parsed domain names returned by the Perl service.

## How to Run

To run this application, you will need to have Python, Perl, and a web browser installed.

**1. Start the Python Data Capture Service:**

You will need to install the required Python libraries first:

```bash
pip install Flask Flask-Cors scapy
```

Then, run the Flask server. Note that `scapy` requires root/administrator privileges to capture packets.

```bash
sudo python app.py
```

The Python service will run on `http://localhost:5000`.

**2. Start the Perl Parsing Service:**

You will need to have `Mojolicious` installed. You can install it via `cpan`:

```bash
cpan Mojolicious
```

Then, run the Perl server:

```bash
morbo parser_app.pl
```

The Perl service will run on `http://localhost:3000`.

**3. Open the Frontend:**

Simply open the `index.html` file in your web browser.

Click the "Start Full Analysis" button to initiate the process. The results will be displayed on the page.

## Technologies Used

*   **Backend**: Python with Flask, Perl with Mojolicious
*   **Packet Capture**: `scapy`
*   **Frontend**: HTML, vanilla JavaScript
*   **Communication**: RESTful APIs, JSON
