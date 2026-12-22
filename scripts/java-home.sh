#!/bin/bash
for home in "${JAVA_HOME:-}" "$(/usr/libexec/java_home 2>/dev/null)"; do
  [[ -n "$home" && -x "$home/bin/java" ]] || continue
  major=$("$home/bin/java" -version 2>&1 | awk -F'"' 'NR==1 {print int($2)}')
  if (( major >= 17 )); then
    echo "$home"
    exit 0
  fi
done
echo "$(brew --prefix)/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"
