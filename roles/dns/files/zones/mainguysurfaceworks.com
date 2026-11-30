; BIND db file for mainguysurfaceworks.com

$TTL 3600
$ORIGIN mainguysurfaceworks.com.

@       IN      SOA     ns1.vpsaddict.com.        jon.soh.re. (
                        2026113004      ; serial number YYYYMMDDNN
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
www             IN      CNAME   mainguysurfaceworks.com.
@               IN      MX      10 mx.zoho.com.
@               IN      MX      20 mx2.zoho.com.
@               IN      MX      50 mx3.zoho.com.
@               300 IN  TXT     "zoho-verification=zb95661711.zmverify.zoho.com"
@               300 IN  TXT     "v=spf1 include:zohomail.com ~all"
zmail._domainkey 300 IN TXT     "v=DKIM1; k=rsa; p=MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQDnuzufsHCPWeEn/SXDiDxkhrxz1zcO6fOaNtBSU+7QEApV9FfAlF5X4faiqhAf8ZiFV88Wqg6dYBPPTm/Rn1xDRv1qy7SukNyaopvH2q3VJ23cR0moZE3uTsVuxuNB8w8Qh83tCDxQ4zJe9TbbFc/AjorBTfHHItKmDKbXrcNDOwIDAQAB"
