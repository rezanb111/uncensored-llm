#!/bin/bash
# اولین اجرا مدل را خودکار می‌کشد (با -e MODEL=... قابل تغییر است)
(
  until curl -sf http://127.0.0.1:11434/api/tags >/dev/null; do sleep 3; done
  ollama list | grep -q "$MODEL" || ollama pull "$MODEL"
) &
exec bash start.sh
