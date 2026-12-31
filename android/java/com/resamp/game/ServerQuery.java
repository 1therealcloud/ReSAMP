package com.resamp.game;

import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;

import java.io.IOException;
import java.net.DatagramPacket;
import java.net.DatagramSocket;
import java.net.InetAddress;
import java.net.InetSocketAddress;
import java.nio.BufferUnderflowException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

// sa-mp's query: the servers tell their name, players and ping themselves
class ServerQuery {
    static final char INFO = 'i';
    static final char CLIENTS = 'c';

    private static final int HEADER_SIZE = 11;            // "SAMP", the address, the port, the opcode
    private static final int MAX_CLIENTS = 100;           // servers with more don't tell them
    private static final long INTERVAL = 4000;

    private static class Request {
        Server server;
        long sent;
    }

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final Map<String, Request> requests = new ConcurrentHashMap<>();
    private final Runnable changed;
    private final DatagramSocket socket;
    private final ExecutorService sender = Executors.newSingleThreadExecutor();
    private final ExecutorService resolver = Executors.newCachedThreadPool();

    ServerQuery(Runnable changed) throws IOException {
        this.changed = changed;
        socket = new DatagramSocket();
        new Thread(this::receive, "query").start();
    }

    void close() {
        socket.close();
        sender.shutdown();
        resolver.shutdown();
        handler.removeCallbacksAndMessages(null);
    }

    // asks again only after a while, so a list may call it each time it draws a row
    void refresh(Server server) {
        long now = SystemClock.elapsedRealtime();
        if (server.asked != 0 && now - server.asked < INTERVAL)
            return;
        server.asked = now;
        server.unanswered++;
        ask(server, INFO);
    }

    void askClients(Server server) {
        if (server.players > 0 && server.players <= MAX_CLIENTS)
            ask(server, CLIENTS);
    }

    private void ask(Server server, char opcode) {
        // a name's lookup may take seconds, the others don't wait for it
        resolver.execute(() -> {
            try {
                InetAddress address = InetAddress.getByName(server.host);
                byte[] ip = address.getAddress();
                if (ip.length != 4)
                    return;
                byte[] packet = {'S', 'A', 'M', 'P', ip[0], ip[1], ip[2], ip[3], (byte) server.port, (byte) (server.port >> 8), (byte) opcode};
                sender.execute(() -> send(server, new InetSocketAddress(address, server.port), packet));
            } catch (IOException | RuntimeException e) {
                Log.i("ReSAMP", "no query of " + server.getAddress() + ": " + e);
            }
        });
    }

    private static String getKey(InetAddress address, int port, char opcode) {
        return address.getHostAddress() + ":" + port + opcode;
    }

    private void send(Server server, InetSocketAddress address, byte[] packet) {
        Request request = new Request();
        request.server = server;
        request.sent = SystemClock.elapsedRealtime();
        requests.put(getKey(address.getAddress(), address.getPort(), (char) packet[HEADER_SIZE - 1]), request);
        try {
            socket.send(new DatagramPacket(packet, packet.length, address));
        } catch (IOException e) {
            Log.i("ReSAMP", "no query of " + address + ": " + e);
        }
    }

    private void receive() {
        byte[] data = new byte[8192];
        while (!socket.isClosed()) {
            DatagramPacket packet = new DatagramPacket(data, data.length);
            try {
                socket.receive(packet);
            } catch (IOException e) {
                continue;
            }
            if (packet.getLength() < HEADER_SIZE)
                continue;
            char opcode = (char) data[HEADER_SIZE - 1];
            Request request = requests.remove(getKey(packet.getAddress(), packet.getPort(), opcode));
            if (request == null)
                continue;
            int ping = (int) (SystemClock.elapsedRealtime() - request.sent);
            ByteBuffer buffer = ByteBuffer.wrap(data.clone(), HEADER_SIZE, packet.getLength() - HEADER_SIZE).order(ByteOrder.LITTLE_ENDIAN);
            handler.post(() -> {
                try {
                    if (opcode == INFO)
                        readInfo(request.server, buffer, ping);
                    else
                        readClients(request.server, buffer);
                } catch (BufferUnderflowException | IllegalArgumentException e) {
                    Log.i("ReSAMP", "a wrong answer of " + request.server.getAddress());
                    return;
                }
                changed.run();
            });
        }
    }

    private static void readInfo(Server server, ByteBuffer buffer, int ping) {
        boolean locked = buffer.get() != 0;
        int players = buffer.getShort() & 0xffff;
        int maxPlayers = buffer.getShort() & 0xffff;
        String name = readText(buffer, buffer.getInt());
        String mode = readText(buffer, buffer.getInt());
        String language = readText(buffer, buffer.getInt());
        server.locked = locked;
        server.players = players;
        server.maxPlayers = maxPlayers;
        server.name = name;
        server.mode = mode;
        server.language = language;
        server.ping = ping;
        server.unanswered = 0;
    }

    private static void readClients(Server server, ByteBuffer buffer) {
        List<Server.Client> clients = new ArrayList<>();
        for (int count = buffer.getShort() & 0xffff; count > 0; count--) {
            Server.Client client = new Server.Client();
            client.name = readText(buffer, buffer.get() & 0xff);
            client.score = buffer.getInt();
            clients.add(client);
        }
        server.clients = clients;
    }

    private static String readText(ByteBuffer buffer, int length) {
        if (length < 0 || length > buffer.remaining())
            throw new BufferUnderflowException();
        byte[] bytes = new byte[length];
        buffer.get(bytes);
        try {
            return StandardCharsets.UTF_8.newDecoder().decode(ByteBuffer.wrap(bytes)).toString().trim();
        } catch (CharacterCodingException e) {
            // the servers don't tell their code page. a latin text has a few letters over 127, a cyrillic one is made of them
            int high = 0, letters = 0;
            for (byte b : bytes) {
                if (b < 0)
                    high++;
                if (b < 0 || Character.isLetter(b))
                    letters++;
            }
            return new String(bytes, Charset.forName(high * 3 > letters ? "windows-1251" : "windows-1252")).trim();
        }
    }
}
