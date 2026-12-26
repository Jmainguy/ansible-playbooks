; BIND db file for mainguyyachts.com

$TTL 3600
$ORIGIN mainguyyachts.com.

@       IN      SOA     ns1.vpsaddict.com.        jon.soh.re. (
                        2026122601      ; serial number YYYYMMDDNN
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
@ IN MX 10 fwd1.porkbun.com.
@ IN MX 20 fwd2.porkbun.com.
@ IN TXT "v=spf1 include:_spf.porkbun.com ~all"
