use Mojolicious::Lite -signatures;

# --- CORS Preflight Handling ---
# This route specifically handles the browser's preflight OPTIONS request.
options '/parse' => sub ($c) {

    # Set the required headers to grant permission for the actual POST request
    $c->res->headers->header( 'Access-Control-Allow-Origin' => '*' );
    $c->res->headers->header(
        'Access-Control-Allow-Methods' => 'POST, OPTIONS' );
    $c->res->headers->header(
        'Access-Control-Allow-Headers' => 'Content-Type' );

# Respond with "204 No Content" to tell the browser the preflight was successful
    $c->render( status => 204, text => '' );
};

# --- Main API Logic ---
# This route handles the actual data parsing.
post '/parse' => sub ($c) {

    # The actual response must also include the Allow-Origin header
    $c->res->headers->header( 'Access-Control-Allow-Origin' => '*' );

    # Get the JSON data sent from the JavaScript
    my $data = $c->req->json;

    my @results;

    # Loop through the array of domain names
    foreach my $line ( @{ $data->{captured_data} } ) {

        # Use a regex to find valid-looking domain names
        if ( $line =~ /([a-zA-Z0-9][a-zA-Z0-9\-\.]{1,61}\.[a-zA-Z]{2,})/ ) {
            push @results, $1;
        }
    }

    # Send the final parsed data back as JSON
    $c->render( json => { parsed_results => \@results } );
};

# Start the Mojolicious web server
app->start;
