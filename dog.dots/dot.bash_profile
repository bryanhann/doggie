bs=$BASH_SOURCE
back=~/.backup/$(basename $bs)
[ -f $back ] && {
    echo SOURCING BACKUP: $back
    source $back
}
while [ -L $bs ]; do bs=$(readlink $bs); done
source $bs.d/init.sh
unset bs
unset back
