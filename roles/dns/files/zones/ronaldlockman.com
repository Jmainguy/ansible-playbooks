; BIND db file for ronaldlockman.com

$TTL 3600
$ORIGIN ronaldlockman.com.

@       IN      SOA     ns1.vpsaddict.com.        jon.jmainguy.com. (
                        2027010201      ; serial number YYYYMMDDnn
                        14400           ; Refresh
                        3600            ; Retry
                        1209600         ; Expire
                        3600            ; Min TTL
                        )

@               IN         NS      ns1.vpsaddict.com.
@               IN         NS      ns2.vpsaddict.com.
@               IN         NS      ns3.vpsaddict.com.
@               IN         A       68.183.148.253
www             IN         CNAME   ronaldlockman.com.
