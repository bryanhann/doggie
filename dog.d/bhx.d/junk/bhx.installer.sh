
cat << FIRST

#=============================================================
#                                                              
#    The bhx installation script                              
#                                                             
#=============================================================
#                                                             
#    Proceeding will curl the [bhx] script to the 
#    directory [~/.local/bin]. Please insure that
#    the directory exists and is on your [\$PATH],
#    and for automatic installation set [\$BHX_YES].
#                                                             
#    Any previous script will be overwritten.
#                                                             
#=============================================================

FIRST

[ -z $BHX_YES ] && echo press enter to continue... && read

BHX_URL=https://bryanpubliccrypt.s3.us-east-1.amazonaws.com/bhx
curl $BHX_URL/__invoke__ -o  ~/.local/bin/bhx

cat << SECOND

#=============================================================#
#
#    Unless curl failed, then [bhx] script should now
#    exist in your local bin.
#
#    This script is the entry point to the [bhx] rescue
#    system.  It is not executable. To use it type:
#
#        . bhx CMD [ARGS]
#    
#    Because of pecularities of sourcing, invoking [. bhx] 
#    without an argument may give spurious results. Don't
#    do that. 
#
#    To get started type:
#
#         . bhx about | less
#
#    Have fun!
#
#=============================================================#

SECOND
