# Que tus proyectos sean tuyos siempre — paso a paso

Para Nikolas (José Nicolás Mendieta Mancuello). Preparado el 2026-12-14.
No es asesoría legal: es la guía práctica. Para un proyecto grande, un
abogado de propiedad intelectual en Paraguay confirma el trámite.

## La idea en una frase

Tu derecho de autor nace solo cuando creás la obra. Todo lo demás es
**probarlo** y **decidir qué pueden hacer los demás**: eso se logra con
fecha pública, tu nombre en el código, una licencia clara y, si querés
el papel oficial, el registro en DINAPI.

## Paso 1 — Tu nombre y fecha en cada proyecto (desde ya, gratis)

En cada repo tuya, estos archivos en la raíz:

- `LICENSE` — la licencia que elegís (ver paso 2).
- `NOTICE` o `AUTOR.md` — «Copyright (c) AÑO José Nicolás Mendieta
  Mancuello (Nikolas). Todos los derechos reservados salvo lo que
  permite la licencia.»
- En el `README.md`: autor, fecha de creación y qué es el proyecto.
- En los archivos de código principales, una línea arriba:
  `// Copyright (c) 2026 José Nicolás Mendieta Mancuello`

## Paso 2 — Elegí la licencia según tu intención

- **Quiero que crezca y nadie lo cierre ni lo venda como propio:**
  GPL-3.0. Quien lo distribuya debe publicar su código y mantener tu
  autoría. Es la que usa Homedroid.
- **Quiero máxima difusión, incluso comercial, con mi nombre:**
  MIT. Cualquiera puede usarlo y vender productos con él, pero debe
  mantener tu aviso de copyright. No te deben plata.
- **Quiero venderlo yo, cerrado:** repo privada y sin licencia
  pública. Público sin licencia = nadie puede usarlo legalmente,
  aunque lo vea.
- **Nombre y logo:** la licencia de código NO protege la marca.
  «N&A», «Homedroid Nikolas» y tus logos se protegen como marca
  (paso 5). En el README aclará: «El nombre y el logo son marca de
  su autor; la licencia no concede derechos sobre ellos.»

## Paso 3 — Prueba de fecha (tu seguro barato)

- Subí el proyecto a tu GitHub apenas nace, aunque sea privado: cada
  commit lleva fecha y autor. Esa historia es prueba de autoría.
- Guardá copia local con fecha (zip) de cada versión importante.
- Nunca borres la historia de commits de un proyecto tuyo.

## Paso 4 — Registro oficial en Paraguay (DINAPI, derecho de autor)

El software se protege como obra (Ley 1328/98). El registro no crea
el derecho, pero da certificado oficial a tu nombre. Trámite en la
Dirección Nacional de Propiedad Intelectual (DINAPI, Asunción):

1. Descargá de dinapi.gov.py el formulario «Solicitud de registro –
   Programas de ordenador o software, base de datos».
2. Completalo y firmalo como autor; adjuntá fotocopia de tu cédula.
3. Depositá un ejemplar de la obra (código fuente/objeto y manuales
   en físico o digital).
4. Pagá la tasa: 1 jornal por hasta 10 obras del mismo autor
   (verificá el monto vigente al presentar).
5. Publicá el edicto 3 días seguidos en un diario de gran circulación
   y entregá las publicaciones en DINAPI.
6. Tras 30 días hábiles sin oposición, retirás el **Certificado de
   Registro** a tu nombre. El trámite completo ronda 3 meses.

Fuentes consultadas el 2026-12-14: Portal Guaraní/DINAPI y
apoyalonuestro.org (campaña de DINAPI). Confirmá tasas y formularios
vigentes en dinapi.gov.py antes de presentar.

## Paso 5 — La marca (nombre/logo), solo si el proyecto crece

En Paraguay el derecho sobre una marca se adquiere con el registro,
no con el uso. Se registra en DINAPI a través de un agente de
propiedad industrial, con búsqueda previa de disponibilidad y tasas
de unos 2 jornales + publicación (verificá montos vigentes). Hacelo
cuando un nombre empiece a valer: N&A, un juego, una app con
usuarios. Antes de eso, alcanza con usarlo públicamente con fecha.

## Paso 6 — Si alguien quiere invertir o monetizar lo tuyo

- Con GPL: no puede cerrar tu código; si quiere vender una versión
  cerrada, necesita tu permiso escrito — ahí negociás vos (licencia
  comercial paga, sociedad, lo que acuerden por escrito).
- Con MIT: puede usarlo comercialmente sin pagarte; tu ganancia es
  reputación, donaciones (GitHub Sponsors/Ko-fi), versión paga con
  extras o servicio alojado.
- Nunca firmes cesión total de derechos sin entenderla: ceder =
  deja de ser tuyo. Licenciar = sigue siendo tuyo y das permiso.

## Checklist para cada proyecto nuevo tuyo

1. Repo en tu GitHub desde el día uno (privada o pública, vos elegís).
2. `LICENSE` + `NOTICE` con tu nombre completo y año.
3. README con autor, fecha y aviso de marca.
4. Commits con tu cuenta; copia local fechada de cada versión.
5. Si el proyecto promete: registro DINAPI (paso 4) y marca (paso 5).
