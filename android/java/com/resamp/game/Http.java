package com.resamp.game;

import java.io.IOException;
import java.net.HttpURLConnection;
import java.net.SocketTimeoutException;
import java.net.URL;

class Http {
    // the answer's here and it's 200, to be disconnected by the caller
    static HttpURLConnection open(String url) throws IOException {
        HttpURLConnection connection;
        try {
            // a network whose ipv6 leads nowhere takes the whole time before ipv4 is tried
            connection = connect(url, 2500);
        } catch (SocketTimeoutException e) {
            connection = connect(url, 15000);
        }
        if (connection.getResponseCode() != HttpURLConnection.HTTP_OK) {
            connection.disconnect();
            throw new IOException("http " + connection.getResponseCode());
        }
        return connection;
    }

    private static HttpURLConnection connect(String url, int timeout) throws IOException {
        HttpURLConnection connection = (HttpURLConnection) new URL(url).openConnection();
        connection.setConnectTimeout(timeout);
        connection.setReadTimeout(20000);
        connection.connect();
        return connection;
    }
}
