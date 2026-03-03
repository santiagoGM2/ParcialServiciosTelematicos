# Parcial Servicios Telematicos
**Estudiante:** Santiago Gomez
**Universidad:** Autonoma de Occidente
**Fecha:** Marzo 3 de 2026

## Infraestructura
| VM | Hostname | IP | Servicio |
|----|----------|----|---------|
| VM1 | maestro.empresa.local | 192.168.56.10 | DNS Maestro BIND9 |
| VM2 | esclavo.empresa.local | 192.168.56.11 | DNS Esclavo BIND9 |
| VM3 | web.empresa.local | 192.168.56.20 | Apache + ngrok |

## Parte 1 - DNS Maestro/Esclavo
Configuré dos servidores DNS con BIND9. El maestro administra la zona directa empresa.local con registros A, AAAA y CNAME, y la zona inversa con registros PTR. El esclavo obtiene las zonas via AXFR automatico. La recursion esta deshabilitada para evitar open resolver y el AXFR esta restringido solo al esclavo.

## Parte 2 - Compresion Apache mod_deflate
Configuré Apache con mod_deflate para comprimir HTML, CSS y JavaScript con gzip. Las imagenes y videos estan excluidos porque ya tienen compresion interna.

### Tabla comparativa por archivo
| Archivo | Sin gzip | Con gzip | Ahorro |
|---------|----------|----------|--------|
| index.html | 2756 B | 1307 B | 52.5% |
| estilos.css | 1369 B | 582 B | 57.4% |
| app.js | 2018 B | 828 B | 58.9% |
| test.jpg | 1282 B | 1282 B | 0% excluido |

### Metricas globales
| Metrica | Sin compresion | Con compresion | Impacto |
|---------|---------------|----------------|---------|
| Bytes descargados | 10671 B | 3121 B | -70.8% |
| Tiempo transferencia | 0.003696 s | 0.007947 s | +115% CPU |

### Analisis critico
El ahorro de ancho de banda fue del 70.8%. El tiempo de procesamiento aumento 115% porque el servidor comprime cada respuesta. Configuré nivel 6 sobre maximo 9 — es el balance estandar que da 85-90% de compresion maxima con menor impacto en CPU.

## Parte 3 - Tunel ngrok
Expuse el servidor Apache a Internet usando ngrok, que crea un tunel inverso seguro sin necesidad de IP publica ni abrir puertos en el router. La compresion gzip sigue funcionando a traves del tunel.
