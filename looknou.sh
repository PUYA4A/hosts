#!/bin/bash

verificare() {

adresa=$(nslookup "$name" "$dns" 2>/dev/null | awk '/^Address: / { print $2 }')
if ! echo "$adresa" | grep -Fxq -- "$ip"; then
	echo "Bogus IP for $name!"
else
	echo "Valid IP for $name!"
fi

}
name="$1"
ip="$2"
dns="$3"

verificare "$name" "$ip" "$dns"
echo "Mihaescu Mihai-Vlad"
