main () {
    unzip -P $1 SECRETS.zip
    source SECRETS/activate.sh
    gh repo clone dirty
}
