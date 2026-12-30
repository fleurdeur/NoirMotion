#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
key="$HOME/noirmotion-release.jks"
[ -e "$key" ] && { echo "$key already exists; keep using it" >&2; exit 1; }
printf 'New keystore password (6+ characters, no backslashes): '
stty -echo 2>/dev/null || true; read -r KEYSTORE_PASSWORD; stty echo 2>/dev/null || true; echo
export KEYSTORE_PASSWORD
keytool -genkeypair -keystore "$key" -storetype PKCS12 -storepass:env KEYSTORE_PASSWORD \
  -alias release -keyalg RSA -keysize 4096 -validity 10000 -dname CN=NoirMotion
keytool -exportcert -keystore "$key" -storepass:env KEYSTORE_PASSWORD -alias release -file "$key.cer"
sha=$(python3 -c 'import hashlib,sys;print(hashlib.sha256(open(sys.argv[1],"rb").read()).hexdigest())' "$key.cer")
python3 - "$sha" <<'PY'
import pathlib, re, sys
p = pathlib.Path("shared/kotlin/app/absentmotion/ui/home/UpdateSource.kt")
p.write_text(re.sub(r'(RELEASE_SIGNER = ")[0-9a-f]{64}', r'\g<1>' + sys.argv[1], p.read_text()))
PY
python3 -c 'import base64,sys;print(base64.b64encode(open(sys.argv[1],"rb").read()).decode())' "$key" > "$key.base64"
rm "$key.cer"
echo "Add GitHub secrets KEYSTORE_BASE64 (contents of $key.base64) and KEYSTORE_PASSWORD."
echo "Back up $key, then commit UpdateSource.kt."
