xquery version "3.1";

declare namespace file = "http://expath.org/ns/file";
declare variable $input-path external := "file:///C:/Users/DAW1/Desktop/TallerUD06LM/retro_vault.xml";
declare variable $output-path external := "C:/Users/DAW1/Desktop/TallerUD06LM/hardware_antes_1985.html";

let $doc := doc($input-path)
let $vault := validate strict { $doc }/RetroGamingVault
let $items := $vault/Item[@categoria = 'Hardware' and xs:integer(AnioLanzamiento) lt 1985]

let $html :=
<html lang="es">
  <head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Hardware antes de 1985 - Retro Gaming Vault</title>
    <link rel="stylesheet" href="styles.css"/>
  </head>
  <body>
    <header class="site-header">
      <div class="brand">
        <span class="logo" aria-hidden="true">🕹️</span>
        <div>
          <h1>Retro Gaming Vault</h1>
          <p>Hardware de la era dorada (antes de 1985).</p>
        </div>
      </div>
    </header>
    <main>
      <section class="intro">
        <h2>Hardware clásico</h2>
        <p>Lista de consolas y equipos vintage que forman parte del patrimonio retro.</p>
      </section>
      <section class="category" id="era-dorada">
        <header>
          <h2>Era Dorada</h2>
          <p>{ count($items) } artículos en categoría Hardware anteriores a 1985.</p>
        </header>
        <div class="category-grid">
          {
            for $item in $items
            return
              <article class="item-card">
                <h3>{ $item/Nombre/text() }</h3>
                <p class="item-category">Fabricante: { $item/Fabricante/text() }</p>
                <div class="item-meta">
                  <span><strong>Año</strong><br/>{ $item/AnioLanzamiento/text() }</span>
                  <span><strong>Estado</strong><br/>{ $item/EstadoConservacion/text() } / 5</span>
                </div>
                <p class="serial"><strong>Serial:</strong> { $item/SerialNumber/text() }</p>
                <p class="item-value">Valor estimado: <strong>{ concat($item/ValorEstimado/text(), ' ', $item/ValorEstimado/@moneda) }</strong></p>
              </article>
          }
        </div>
      </section>
    </main>
    <footer>
      <p>Consulta 1: Catálogo de hardware antes de 1985.</p>
      <p>Datos validados contra <code>retro_vault.xsd</code>.</p>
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
