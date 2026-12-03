#!/usr/bin/env bash

cloud-init status --wait

_export () { export $1="$2" ; }
_export PASS       z665dog
_export URL        https://bryanpubliccrypt.s3.us-east-1.amazonaws.com
_export VAULT      dog.vault
_export GH_TOKEN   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
_export DOG_REPO   ~/dog.tmp

curl $URL/$VAULT.zip --output $VAULT.zip
[ ! -d $VAULT ] && unzip -P $PASS $VAULT.zip
source ~/$VAULT/activate.sh
sleep 10
gh config set git_protocol ssh
if [ ! -f $DOG_REPO/dog ]; then
    rm -rf $DOG_REPO    
    git clone https://github.com/bryanhann/doggie $DOG_REPO -b launch
fi
$DOG_REPO/install -y

