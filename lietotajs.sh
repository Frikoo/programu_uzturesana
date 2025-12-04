#!/bin/bash

# Pielietošana:
# ./lietotajs.sh "Vārds" 2000

name="$1"
birth_year="$2"
file="Lietotaji.txt"

echo "Sāk darbību..."

# 1. Pārbaudām, vai fails eksistē

if [ -f "$file" ]; then
    echo "Fails \"$file\" jau eksistē."
else
    echo "Fails \"$file\" neeksistē. Izveidoju failu..."
    touch "$file"
    echo "Fails \"$file\" izveidots."
fi

# 2. Paņemam tekošo gadu

current_year=$(date +%Y)
echo "Pašreizējais gads: $current_year"

# 3. Aprēķinām vecumu

age=$(( current_year - birth_year ))
echo "Lietotāja vecums: $age"

# 4. Nosakām, vai ir pilngadīgs

if [ "$age" -ge 18 ]; then
    status="Lietotājs ir pieaugušais"
else
    status="Lietotājs nav pieaugušais"
fi
echo "Statuss: $status"

# 5. Pierakstām Lietotaji.txt failā

echo "Pievienoju ierakstu failam \"$file\"..."
echo "$name; $birth_year; $age; $status" >> "$file"
echo "Ieraksts pievienots."

echo "Darbs pabeigts."
