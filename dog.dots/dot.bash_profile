bs=$BASH_SOURCE
while [ -L $bs ]; do bs=$(readlink $bs); done
source $bs.d/init.sh
unset bs
