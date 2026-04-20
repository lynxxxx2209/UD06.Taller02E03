xquery version "3.1";

declare namespace file = "http://expath.org/ns/file";
declare variable $input-path external := "file:///C:/Users/DAW1/Desktop/TallerUD06LM/retro_vault.xml";
declare variable $serial external := "SN-000001#MA";
declare variable $output-path external := "C:/Users/DAW1/Desktop/TallerUD06LM/certificado_SN-000001-MA.html";

let $doc := doc($input-path)
let $vault := validate strict { $doc }/RetroGamingVault
let $item := $vault/Item[SerialNumber = $serial]

let $content :=
  if (empty($item)) then
    <section class="intro">
      <h2>Certificado no encontrado</h2>
      <p>No hay ningún ítem con el Serial Number <strong>{ $serial }</strong> en la colección validada.</p>
    </section>
  else
    (
      <section class="intro">
        <h2>Certificado de autenticidad</h2>
        <p>Detalle oficial del ítem con serial <strong>{ $serial }</strong>.</p>
      </section>,
      <article class="certificate">
        <h3>{ $item/Nombre/text() }</h3>
        <p class="item-category">Categoría: { $item/@categoria }</p>
        <div class="item-meta">
          <span><strong>Fabricante</strong><br/>{ $item/Fabricante/text() }</span>
          <span><strong>Año</strong><br/>{ $item/AnioLanzamiento/text() }</span>
          <span><strong>Estado</strong><br/>{ $item/EstadoConservacion/text() } / 5</span>
        </div>
        <p class="serial"><strong>Serial:</strong> { $item/SerialNumber/text() }</p>
        <p class="item-value">Valor estimado: <strong>{ concat($item/ValorEstimado/text(), ' ', $item/ValorEstimado/@moneda) }</strong></p>
      </article>
    )

let $html :=
<html lang="es">
  <head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Certificado { $serial } - Retro Gaming Vault</title>
    <link rel="stylesheet" href="styles.css"/>
  </head>
  <body>
    <header class="site-header">
      <div class="brand">
        <span class="logo" aria-hidden="true">🕹️</span>
        <div>
          <h1>Retro Gaming Vault</h1>
          <p>Certificado de autenticidad por Serial Number.</p>
        </div>
      </div>
    </header>
    <main>
      { $content }
    </main>
    <footer>
      <p>Consulta 3: Certificado por Serial Number.</p>
    </footer>
  </body>
</html>

return file:write(
  $output-path,
  $html,
  map {
    "method": "html",
    "version": "5.0",
    "indent": "yes",
    "omit-xml-declaration": "yes",
    "encoding": "UTF-8"
  }
)
