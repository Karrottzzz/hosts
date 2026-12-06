#!/bin/bash
echo "Script modificat de andrr4"
# verifica_ip <nume> <ip> <server_dns>
# Intoarce 0 daca IP-ul apartine lui <nume> conform serverului DNS dat,
# altfel afiseaza mesajul de eroare si intoarce 1.
verifica_ip() {
    local nume="$1"
    local ip="$2"
    local server="$3"
    local adrese

    # adresele din raspunsul serverului DNS (doar cele de dupa "Name:")
    adrese=$(nslookup "$nume" "$server" | awk '/^Name:/{gasit=1} gasit && /^Address:/{print $2}')

    if echo "$adrese" | grep -qx "$ip"; then
        return 0
    else
        echo "Bogus IP for $nume in /etc/hosts!"
        return 1
    fi
}

# serverul DNS: primul argument al scriptului, implicit 8.8.8.8
server_dns="${1:-8.8.8.8}"

cat /etc/hosts | while read ip nume restul; do
    case "$ip" in
        ""|\#*) continue ;;
    esac
    [[ "$ip" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]] || continue

    verifica_ip "$nume" "$ip" "$server_dns"
done
