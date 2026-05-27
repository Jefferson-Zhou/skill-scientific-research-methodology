#!/usr/bin/env bash
# viewer.sh — 后台守护 scientific-research-methodology 评估 viewer
# 用法:
#   ./viewer.sh start [benchmark-example]   # 默认 benchmark-example
#   ./viewer.sh stop
#   ./viewer.sh status
#   ./viewer.sh restart [benchmark-example]
#   ./viewer.sh logs

set -euo pipefail

ROOT="/Users/jsz/Downloads/skill"
WORKSPACE="${ROOT}/scientific-research-methodology-workspace"
SKILL_CREATOR="/Users/jsz/.claude/plugins/cache/anthropic-agent-skills/document-skills/690f15cac7f7/skills/skill-creator"
VIEWER="${SKILL_CREATOR}/eval-viewer/generate_review.py"
PYTHON="${PYTHON:-/opt/local/bin/python3.12}"
PORT="${PORT:-3117}"

PID_FILE="${ROOT}/.viewer.pid"
LOG_FILE="${ROOT}/.viewer.log"

iteration_dir() {
  echo "${WORKSPACE}/${1:-benchmark-example}"
}

previous_dir() {
  case "${1:-benchmark-example}" in
    benchmark-example) echo "" ;;
    iteration-1) echo "" ;;
    iteration-2) echo "${WORKSPACE}/iteration-1" ;;
    *)
      local n="${1#iteration-}"
      local prev="$((n - 1))"
      [[ "$prev" -ge 1 ]] && echo "${WORKSPACE}/iteration-${prev}" || echo ""
      ;;
  esac
}

is_running() {
  [[ -f "$PID_FILE" ]] || return 1
  local pid
  pid="$(cat "$PID_FILE")"
  kill -0 "$pid" 2>/dev/null
}

cmd_start() {
  local iter="${1:-benchmark-example}"
  local idir
  idir="$(iteration_dir "$iter")"
  local prev
  prev="$(previous_dir "$iter")"
  local benchmark="${idir}/benchmark.json"

  if [[ ! -d "$idir" ]]; then
    echo "ERROR: iteration not found: $idir" >&2
    exit 1
  fi
  if [[ ! -f "$VIEWER" ]]; then
    echo "ERROR: viewer script missing: $VIEWER" >&2
    exit 1
  fi

  if is_running; then
    echo "viewer already running (pid $(cat "$PID_FILE")) on http://127.0.0.1:${PORT}/"
    return 0
  fi

  local args=("$idir" --skill-name scientific-research-methodology)
  [[ -f "$benchmark" ]] && args+=(--benchmark "$benchmark")
  [[ -n "$prev" && -d "$prev" ]] && args+=(--previous-workspace "$prev")

  : > "$LOG_FILE"
  nohup "$PYTHON" "$VIEWER" "${args[@]}" >>"$LOG_FILE" 2>&1 &
  echo $! > "$PID_FILE"
  sleep 1

  if is_running; then
    echo "viewer started (pid $(cat "$PID_FILE")) iteration=$iter"
    echo "URL: http://127.0.0.1:${PORT}/"
    echo "log: $LOG_FILE"
  else
    echo "ERROR: viewer failed to start. tail of log:" >&2
    tail -n 30 "$LOG_FILE" >&2
    rm -f "$PID_FILE"
    exit 1
  fi
}

cmd_stop() {
  if ! is_running; then
    echo "viewer not running"
    rm -f "$PID_FILE"
    return 0
  fi
  local pid
  pid="$(cat "$PID_FILE")"
  kill "$pid" 2>/dev/null || true
  sleep 0.5
  kill -9 "$pid" 2>/dev/null || true
  rm -f "$PID_FILE"
  echo "viewer stopped (pid $pid)"
}

cmd_status() {
  if is_running; then
    local pid
    pid="$(cat "$PID_FILE")"
    echo "running pid=$pid url=http://127.0.0.1:${PORT}/"
    lsof -nP -iTCP:"$PORT" 2>/dev/null | grep LISTEN || true
  else
    echo "not running"
    exit 1
  fi
}

cmd_logs() {
  [[ -f "$LOG_FILE" ]] || { echo "no log yet"; exit 1; }
  tail -n 50 "$LOG_FILE"
}

case "${1:-}" in
  start)   shift; cmd_start "${1:-benchmark-example}" ;;
  stop)    cmd_stop ;;
  status)  cmd_status ;;
  restart) shift; cmd_stop; cmd_start "${1:-benchmark-example}" ;;
  logs)    cmd_logs ;;
  *)
    cat <<EOF
usage: $0 {start|stop|status|restart|logs} [benchmark-example|iteration-N]
  start [iter]    background viewer (default benchmark-example)
  stop            kill background viewer
  status          show pid + listening socket
  restart [iter]  stop then start
  logs            tail viewer log
env: PYTHON (default /opt/local/bin/python3.12), PORT (default 3117)
EOF
    exit 2
    ;;
esac
