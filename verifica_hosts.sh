#!/bin/bash

cat /etc/hosts | while read ip nume restul; do
    # sare peste linii goale si comentarii
    case "$ip" in
        ""|\#*) continue ;;
    esac

    # pastreaza doar adresele IPv4 (4 octeti separati prin punct)
    [[ "$ip" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]] || continue

    # adresele intoarse de nslookup pentru acest nume (doar cele de dupa "Name:")
    adrese=$(nslookup "$nume" | awk '/^Name:/{gasit=1} gasit && /^Address:/{print $2}')

    # daca IP-ul din /etc/hosts nu e printre ele
    if ! echo "$adrese" | grep -qx "$ip"; then
        echo "Bogus IP for $nume in /etc/hosts!"
    fi
done
