while read -r ip host rest; do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi

    resolved_ip=$(nslookup "$host" 2>/dev/null | awk '/^Address: / { print $2 }' | tail -n 1)

    if [[ "$resolved_ip" == "$ip" ]]; then
        echo "[OK] $host -> $ip"
    else
        echo "[INVALID] $host: in /etc/hosts este $ip, DNS raspunde cu ${resolved_ip:-nimic}"
    fi
done < /etc/hosts

