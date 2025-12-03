#!/bin/bash

###SMTP Konfig szükséges a működéshez.

RECIPIENT="e-mail-cím"

MIN_MEM_MB=512

if systemctl is-active apache2; then
	echo "Apache2: Aktív."
else
	MAIL_SUBJECT="Apache Szolgáltatás figyelmeztetés: Inaktív!"
	MAIL_BODY="FIgyelem! Az apache2 szolgáltatás inaktív vagy hibás az $(hostname) hoszton !"
	echo "$MAIL_BODY" | mail -s "$MAIL_SUBJECT" "$RECIPIENT"

fi

AVAILABLE_MEM=$(free -m | awk 'NR==2{print $7}')

if [ "$AVAILABLE_MEM" -lt "$MIN_MEM_MB" ]; then
	MAIL_SUBJECT="Memória figyelmeztetés: Nem elegendő memória!"
	MAIL_BODY="Figyelem! A rendelkezésre álló memória az $(hostname) hosztonaz minimum alá esett."
	echo "$MAIL_BODY" | mail -s "$MAIL_SUBJECT" "$RECIPIENT"

else
	echo "Memória elegendő."

fi

