# \# Parcial Servicios Telematicos

# \*\*Estudiante:\*\* Santiago Gomez  

# \*\*Universidad:\*\* Autonoma de Occidente  

# \*\*Fecha:\*\* Marzo 3 de 2026

# 

# ---

# 

# \## Parte 1 - DNS Maestro/Esclavo (2.0 pts)

# 

# Configure dos servidores DNS con BIND9 en Ubuntu 22.04. El maestro administra la zona directa empresa.local y la zona inversa 56.168.192.in-addr.arpa. El esclavo replica automaticamente via AXFR.

# 

# \### Registros configurados

# 

# | Tipo | Nombre | Valor |

# |------|--------|-------|

# | A | maestro.empresa.local | 192.168.56.10 |

# | A | esclavo.empresa.local | 192.168.56.11 |

# | A | web.empresa.local | 192.168.56.20 |

# | AAAA | maestro.empresa.local | fd00::10 |

# | AAAA | esclavo.empresa.local | fd00::11 |

# | AAAA | web.empresa.local | fd00::20 |

# | CNAME | ftp.empresa.local | web.empresa.local |

# | CNAME | correo.empresa.local | web.empresa.local |

# | PTR | 10.56.168.192 | maestro.empresa.local |

# | PTR | 11.56.168.192 | esclavo.empresa.local |

# | PTR | 20.56.168.192 | web.empresa.local |

# 

# \### Seguridad

# \- Recursion deshabilitada: retorna REFUSED ante consultas externas, evitando ser open resolver

# \- AXFR restringido: solo 192.168.56.11 puede transferir la zona, cualquier otra IP recibe Transfer failed

# 

# \### Tolerancia a fallos

# Con el maestro apagado, el esclavo sigue resolviendo todos los registros desde su copia local.

# 

# \### Comandos de validacion

# ```bash

# dig @192.168.56.10 web.empresa.local

# dig @192.168.56.10 web.empresa.local AAAA

# dig @192.168.56.10 ftp.empresa.local

# dig @192.168.56.10 -x 192.168.56.20

# dig @192.168.56.11 web.empresa.local

# dig @192.168.56.10 google.com

# dig @192.168.56.20 empresa.local AXFR

# ```

# 

# ---

# 

# \## Parte 2 - Compresion Apache mod\_deflate (2.0 pts)

# 

# Configure Apache con mod\_deflate para comprimir HTML, CSS y JavaScript con gzip. Las imagenes y videos estan excluidos porque ya tienen compresion interna. Configure ademas un DNS local para resolver parcial.santiago-gomez.com apuntando a 192.168.56.20.

# 

# \### Tabla comparativa por archivo

# 

# | Archivo | Sin gzip | Con gzip | Ahorro |

# |---------|----------|----------|--------|

# | index.html | 2756 B | 1307 B | 52.5% |

# | estilos.css | 1369 B | 582 B | 57.4% |

# | app.js | 2018 B | 828 B | 58.9% |

# | test.jpg | 1282 B | 1282 B | 0% excluido |

# 

# \### Metricas globales

# 

# | Metrica | Sin compresion | Con compresion | Impacto |

# |---------|---------------|----------------|---------|

# | Bytes descargados | 10671 B | 3121 B | -70.8% |

# | Tiempo transferencia | 0.003696 s | 0.007947 s | +115% CPU |

# 

# \### Analisis critico

# La compresion redujo 70.8% el ancho de banda pero aumento 115% el tiempo de procesamiento. Configure nivel 6 sobre maximo 9 — balance estandar que entrega 85-90% de compresion maxima con menor impacto en CPU. Las imagenes estan excluidas porque recomprimirlas consumiria CPU sin reducir el tamano.

# 

# ---

# 

# \## Parte 3 - Tunel ngrok (1.0 pt)

# 

# Expuse el servidor Apache a Internet usando ngrok, que crea un tunel inverso seguro sin IP publica ni configuracion de router. La compresion gzip sigue activa a traves del tunel.

# 

# \### Verificacion

# ```bash

# curl -H "Accept-Encoding: gzip" -I https://hyenoid-unangrily-arya.ngrok-free.dev

# \# content-encoding: gzip confirmado

# ```

# 

# ---

# 

# \## Estructura del repositorio

# ```

# ParcialServiciosTelematicos/

# ├── Vagrantfile

# ├── README.md

# └── configs/

# &nbsp;   ├── maestro/

# &nbsp;   │   ├── named.conf.options

# &nbsp;   │   ├── named.conf.local

# &nbsp;   │   ├── db.empresa.local

# &nbsp;   │   └── db.192.168.56

# &nbsp;   ├── esclavo/

# &nbsp;   │   ├── named.conf.options

# &nbsp;   │   └── named.conf.local

# &nbsp;   └── web/

# &nbsp;       ├── named.conf.options

# &nbsp;       ├── named.conf.local

# &nbsp;       ├── db.santiago-gomez.com

# &nbsp;       ├── compresion.conf

# &nbsp;       ├── index.html

# &nbsp;       └── pagina\_personalizada.html

# ```

