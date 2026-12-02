#!/bin/bash

cat /etc/hosts | while read -r ip name
do
	if [[ ! $ip =~ ^# && -n $name && ! $name == localhost && ! $name == nanterre-puskin && ! $ip == *":"* ]]; then
		adresa=$(nslookup "$name" 8.8.8.8 2>/dev/null | awk '/^Address: / { print $2 }')
		if ! echo "$adresa" | grep -Fxq -- "$ip"; then
			echo "Bogus IP for $name in /etc/hosts!"
		fi
	fi
done
