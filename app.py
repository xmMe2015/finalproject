from flask import Flask, jsonify
from flask_cors import CORS # Import CORS
from scapy.all import sniff, DNS, DNSQR

app = Flask(__name__)
# IMPORTANT: Enable CORS to allow the JavaScript on port 8000
# to make requests to this server on port 5000.exit
CORS(app)

captured_queries = []

def process_dns_packet(packet):
    """Callback function for scapy to extract DNS query names."""
    if packet.haslayer(DNSQR):
        query_name = packet[DNSQR].qname.decode('utf-8')
        print(f"Captured DNS Query: {query_name}")
        captured_queries.append(query_name)

@app.route('/analyze')
def analyze_network():
    """API endpoint to trigger packet capture and return raw data."""
    global captured_queries
    captured_queries = []

    print("Starting packet capture for 5 seconds...")
    # Note: Requires root/administrator privileges.
    sniff(filter="udp port 53", prn=process_dns_packet, count=15, timeout=5)
    print("Packet capture finished. Sending raw data to client.")

    # Just return the raw list of queries as JSON
    return jsonify({"captured_data": captured_queries})

if __name__ == '__main__':
    # This server will run on the default port 5000.
    app.run(debug=True, port=5000)