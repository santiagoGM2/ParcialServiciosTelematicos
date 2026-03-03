# Parcial Servicios Telematicos - Santiago Gomez - UAO 2026

## Infraestructura
| VM | Hostname | IP | Servicio |
|----|----------|----|---------|
| VM1 | maestro.empresa.local | 192.168.56.10 | DNS Maestro BIND9 |
| VM2 | esclavo.empresa.local | 192.168.56.11 | DNS Esclavo BIND9 |
| VM3 | web.empresa.local | 192.168.56.20 | Apache + ngrok |

## Estructura
- Vagrantfile
- configs/maestro/ - DNS Maestro
- configs/esclavo/ - DNS Esclavo
- configs/web/ - Apache + DNS local
