export d3=s3://dogopen
export xPATH=s3://dogopen/bhx
export xURL=https://dogopen.s3.us-east-1.amazonaws.com/bhx
export xCACHE=~/__BHX__
mkdir -p $xCACHE
x:err  ()   { echo "bhx error: $*" >&2               ; }
x:sh   ()   { curl -fs $xURL/$1 | sh                 ; }
x:cache ()   {
    mkdir -p $xCACHE
    local src=$xURL/$1
    local dst=$xCACHE/$1
    [ ! -f $dst ] && curl -fs $src --output $dst
    [ ! -f $dst ] && x:err bad command: $1
    [ ! -f $dst ] && return 99
    echo $dst
}

x:bhx () { 
    cached=$(x:cache $1) || return 99
    cat $cached | sh
}

x:bhx $*
