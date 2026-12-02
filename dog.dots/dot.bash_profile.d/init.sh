#
#  Source all files in this folder that start with a 
#  numerical prefix, in order.
#
#  If the file [~/DEBUG] exists, be verbose.
#
#  This is a standard initialization script for all
#  folders like this.  An identical copy of this 
#  script should exist in [~/.bash_profile.], in
#  [~/.bashrc.d], and elsewhere as appropriate.
#
#  It should be invoked by a calling script in 
#  the parent directory via the single line
#
#        [. ${BASH_SOURCE[0]}.d/init.sh]
#
#  with the caveat that this line will work only
#  if the calling script was itself sourced with
#  its FULL PATHNAME. This condition may be
#  reasonably assumed in the case of startup
#  scripts like [.bashrc].
#

for rc in $(ls $(dirname ${BASH_SOURCE[0]})/[0-9]*); do
[ -f ~/DEBUG ] && echo >&2 DEBUG: source $rc
source $rc
done
unset rc

