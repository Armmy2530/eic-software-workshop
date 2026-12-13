# System & GPU Monitoring (`nvidia-smi`, `nvtop`, `btop`)

Use these tools when Walkie's onboard computer (**RTX 5090**) or your dev laptop lags, freezes, or hits CUDA Out-Of-Memory errors.

## 1. `nvidia-smi` (NVIDIA Driver Built-In)

Included automatically with the NVIDIA Linux driver (or CUDA inside WSL2):

```bash
nvidia-smi               # One-shot snapshot of GPU %, VRAM, temp, and GPU processes
watch -n 1 nvidia-smi    # Refresh every 1 second (Ctrl+C to stop)
```

## 2. `nvtop` (Live GPU Process Graph)

Available directly in Ubuntu 24.04 `apt`:

```bash
sudo apt update && sudo apt install -y nvtop
nvtop
```

Press `q` to quit. Great for watching VRAM climb/drop as perception or LLM nodes start up.

## 3. `btop` (CPU, RAM, Disk & Network Monitor)

Available directly in Ubuntu 24.04 `apt`:

```bash
sudo apt update && sudo apt install -y btop
btop
```

Useful keys inside `btop`:
- `/` — Filter processes by name (e.g. `ros2`, `python`, `gazebo`)
- `k` — Send signal (kill) to a runaway process
- `q` — Quit
