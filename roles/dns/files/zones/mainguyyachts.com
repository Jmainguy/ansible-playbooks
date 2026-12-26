; BIND db file for mainguyyachts.com

$TTL 3600
$ORIGIN mainguyyachts.com.

@       IN      SOA     ns1.vpsaddict.com.        jon.soh.re. (
                        2026122603      ; serial number YYYYMMDDNN
                        14400           ; Refresh
                        3600            ; Retry
                        1209600         ; Expire
                        3600            ; Min TTL
                        )

@               IN         NS      ns1.vpsaddict.com.
@               IN         NS      ns2.vpsaddict.com.
@               IN         NS      ns3.vpsaddict.com.
@               IN      A       68.183.148.253
@               IN      AAAA    2604:a880:800:14::2fda:a000
www             IN      CNAME   mainguyyachts.com.
@ 300 IN TXT "zoho-verification=zb66250566.zmverify.zoho.com"
@ 300 IN MX 10 mx.zoho.com.
@ 300 IN MX 20 mx2.zoho.com.
@ 300 IN MX 50 mx3.zoho.com.
@ 300 IN TXT "v=spf1 include:zohomail.com ~all"
zmail._domainkey 300 IN TXT "v=DKIM1; k=rsa; p=MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCJ2YT3lxSjWYZthxJL8LkQKzPCGfNeTtT2a6ibTrfwjdmfELbZQztjH8hTfF5D1vcZloB4RcgUvEA5e0Kq+GciZIEBdnIADXSszPVFN63K0iX13a6nZtKuc5tbSK8zP3y4LwTDL3nt3E6nv4OUdjPQqBJt9O2f1y/f0oXwgKYXcwIDAQAB"
