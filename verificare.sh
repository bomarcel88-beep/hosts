
#!/bin/bash

verifica_ip() {
    local hostname="$1"
    local ip="$2"
    local dns_server="$3"

    if [[ ! "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
        echo "Adresa IP nu este valida"
        return 1
    fi

    local valid=true
    IFS='.' read -ra octets <<< "$ip"

    for octet in "${octets[@]}"; do
        if (( octet > 255 )); then
            valid=false
        fi
    done

    if [ "$valid" = false ]; then
        echo "Adresa IP nu este valida"
        return 1
    fi

    local rezultat
    rezultat=$(dig +short @"$dns_server" "$hostname" A)

    if echo "$rezultat" | grep -Fxq "$ip"; then
        echo "$hostname -> $ip VALID"
        return 0
    else
        echo "$hostname -> $ip INVALID"
        return 1
    fi
}

verifica_ip "google.com" "8.8.8.8" "8.8.8.8"
echo "Bogdan"


