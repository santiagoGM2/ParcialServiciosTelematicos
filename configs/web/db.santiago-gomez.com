$TTL    86400
@       IN      SOA     web.santiago-gomez.com. admin.santiago-gomez.com. (
                        2026030301  ; Serial
                        3600        ; Refresh
                        1800        ; Retry
                        604800      ; Expire
                        86400 )     ; Negative TTL

@       IN      NS      web.santiago-gomez.com.
@       IN      A       192.168.56.20
web     IN      A       192.168.56.20
parcial IN      A       192.168.56.20
www     IN      A       192.168.56.20
