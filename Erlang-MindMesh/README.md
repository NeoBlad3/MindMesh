# MindMesh

MindMesh is a distributed, real-time brainstorming application written in Erlang. Nodes automatically discover each other, and ideas are broadcast across the network. Each node applies a small random mutation to the ideas it receives, creating a chaotic and creative brainstorming session.

## Project Structure

```
mindmesh/
├─ src/
│  ├─ mindmesh.app.src      # Application resource file
│  ├─ mindmesh_server.erl   # Node + supervision
│  ├─ mindmesh_client.erl   # CLI interaction
│  └─ mindmesh_mutator.erl  # Random mutations of ideas
├─ test/
│  └─ mindmesh_tests.erl
├─ rebar.config
└─ README.md
```

## Prerequisites

You need a working Erlang/OTP installation (R24 or later recommended).

## Compilation

This project is set up to be built with `rebar3`.

1.  **Navigate to the project directory:**
    ```sh
    cd mindmesh
    ```

2.  **Compile the code:**
    ```sh
    rebar3 compile
    ```

This will create an `_build/default/lib/mindmesh/ebin` directory containing the compiled `.beam` files.

### Manual Compilation

If you do not have `rebar3`, you can compile the code manually:

1.  **Create an `ebin` directory:**
    ```sh
    mkdir ebin
    ```

2.  **Compile the source files:**
    ```sh
    erlc -o ebin src/*.erl
    ```

## Usage

The following instructions assume you have compiled the code and the resulting `.beam` files are in a directory named `ebin`.

### Start the first node

Open a terminal and run:

```sh
erl -sname brain1 -pa ebin -s mindmesh_server start
```

This starts a node named `brain1`. To begin brainstorming, start the client CLI:

```erlang
% In the Erlang shell that appears:
mindmesh_client:cli().
```

### Start and connect a second node

Open a second terminal and run:

```sh
erl -sname brain2 -pa ebin -s mindmesh_client connect 'brain1@your_hostname'
```

Replace `'brain1@your_hostname'` with the full name of the first node. You can find the hostname by running `hostname` in the first terminal. This will start a second node, connect to the first, and drop you into the CLI for brainstorming.

### Brainstorm in real time

Once connected, you can type your ideas into the terminal:

```
[You] Idea: Build a flying car 🚗💨
[Node2] Idea: Build a glowing flying car 🚗✨
[Node3] Idea: Build a glowing flying car with emojis 🚗✨🔥
```
