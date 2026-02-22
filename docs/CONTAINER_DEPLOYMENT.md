# Container Deployment

## Podman Deployment

### Build Image

```bash
podman build -t langchain-anchors:latest .
```

### Run Container

```bash
podman run -d --name langchain-anchors \
  -v $(pwd)/data:/data \
  langchain-anchors:latest
```

### Development Mode

```bash
podman run -it --rm \
  -v $(pwd):/workspace \
  langchain-anchors:latest /bin/bash
```

## Volume Mounts

Mount persistent storage for state and checkpoints:

- `/data/state` - Agent state persistence
- `/data/checkpoints` - Workflow checkpoints
- `/data/logs` - Application logs
