#!/bin/bash

# $1 = nume host, $2 = IP, $3 = server DNS
check_ip() {
  realips=$(nslookup "$1" "$3" 2>/dev/null | grep "^Address" | grep -v "#" | awk '{print $2}')
  if ! echo "$realips" | grep -qx "$2"; then
    echo "Bogus IP for $1 in /etc/hosts!"
  fi
}

cat /etc/hosts | while read ip name rest
do
  case "$ip" in
    ""|\#*|*:*) continue ;;
  esac
  case "$name" in
    localhost|$(hostname)) continue ;;
  esac
  check_ip "$name" "$ip" 8.8.8.8
done
exit 0
