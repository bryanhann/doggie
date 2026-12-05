cat >&2 <<EOF

README -- version 0

The Dog Bucket
--------------

The master has just created a new AWS S3 BUCKET with the s3 prefix:

        s3://dogopen

This is to be known as 'the doggie bucket'. We will refer to files
and folders in this bucket as 'doggie files' and 'doggie folders',
and the prefix itself 'the doggie prefix'

Master deems this bucket to be PUBLICALLY READABLE.

We are to see to this becoming so. Master also deems (so should we)
that Master alone may mutate this bucket save for the two folders,
called 'wild' and 'open', with the s3 prefixes:

        s3://dogopen/wild
        s3://dogopen/open

We may mutate the 'wild' at will.  Mutation of 'open' is to be
mediated by self vetted scripts (with master's oversight).
    
For convenience, sourcing this file will export to our environment
some names that will simplify our aws s3 incantations.

EOF

export d3=s3://dogopen
export d3w=s3://dogopen/wild
export d3o=s3://dogopen/open
