#!/bin/bash

# Import the secret key
gpg --batch --yes --passphrase "$GPG_PASSPHRASE" --import /keys/test.sec.asc

# Decrypt the file
gpg --batch --yes --passphrase "$GPG_PASSPHRASE" --output /data/decrypted.txt --decrypt /data/encrypted.asc