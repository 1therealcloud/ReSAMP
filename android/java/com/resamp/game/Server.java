package com.resamp.game;

import java.util.ArrayList;
import java.util.List;

// one of the lists' servers. the ui thread's
class Server {
    static final int DEFAULT_PORT = 7777;

    static class Client {
        String name;
        int score;
    }

    final String host;
    final int port;
    String name = "";
    String mode = "";
    String language = "";
    String version = "";
    String password = "";
    int players;
    int maxPlayers;
    boolean locked;

    long asked;            // SystemClock.elapsedRealtime
    int unanswered;
    int ping = -1;
    List<Client> clients = new ArrayList<>();

    Server(String host, int port) {
        this.host = host;
        this.port = port;
    }

    // null if it isn't an address
    static Server parse(String address) {
        String[] parts = address.trim().split(":");
        if (parts.length > 2 || !parts[0].matches("[A-Za-z0-9._-]+"))
            return null;
        // numbers alone are an ip, the system would take 1.2.3 for one too
        if (parts[0].matches("[0-9.]+") && !parts[0].matches("((25[0-5]|2[0-4]\\d|1?\\d?\\d)(\\.|$)){4}"))
            return null;
        try {
            int port = parts.length == 2 ? Integer.parseInt(parts[1]) : DEFAULT_PORT;
            return port > 0 && port <= 65535 ? new Server(parts[0], port) : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    String getAddress() {
        return host + ":" + port;
    }

    boolean isOffline() {
        return unanswered >= 2;
    }

    boolean matches(String filter) {
        return filter.isEmpty() || (name + '\n' + mode + '\n' + language + '\n' + getAddress()).toLowerCase().contains(filter);
    }
}
