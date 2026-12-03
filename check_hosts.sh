verifica_ip() {
    local host="$1"
    local expected_ip="$2"
    local dns_server="$3"

    local resolved_ip
    resolved_ip=$(nslookup "$host" "$dns_server" 2>/dev/null | awk '/^Address: / { print $2 }' | tail -n 1)

    if [[ "$resolved_ip" == "$expected_ip" ]]; then
        echo "[OK] $host ($expected_ip) validat prin DNS $dns_server"
        return 0
    else
        echo "[EROARE] $host: asteptat $expected_ip, primit ${resolved_ip:-nimic} (DNS: $dns_server)"
        return 1
    fi
}

DNS_SERVER="${1:-8.8.8.8}"

while read -r ip host rest; do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi

    verifica_ip "$host" "$ip" "$DNS_SERVER"
done < /etc/hosts
