xquery version "3.1";

declare namespace file = "http://expath.org/ns/file";
declare variable $input-path external := "file:///C:/Users/DAW1/Desktop/TallerUD06LM/retro_vault.xml";
declare variable $output-path external := "C:/Users/DAW1/Desktop/TallerUD06LM/estado_conservacion_5.html";

let $doc := doc($input-path)
let $vault := validate strict { $doc }/RetroGamingVault
let $items := $vault/Item[xs:integer(EstadoConservacion) = 5]

let $html :=
<html lang="es">
  <head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Informe Estado 5 - Retro Gaming Vault</title>
    <link rel="stylesheet" href="styles.css"/>
  </head>
  <body>
    <header class="site-header">
      <div class="brand">
        <span class="logo" aria-hidden="true">🕹️</span>
        <div>
          <h1>Retro Gaming Vault</h1>
          <p>Informe de objetos en estado de conservación 5.</p>
        </div>
      </div>
    </header>
    <main>
      <section class="intro">
        <h2>Estado Menta</h2>
        <p>Listado de ítems perfectos para exposición y certificación.</p>
      </section>
      <section class="category" id="estado-5">
        <header>
          <h2>Estado 5</h2>
          <p>{ count($items) } objetos con conservación máxima.</p>
        </header>
        <div class="category-grid">
          {
            for $item in $items
            return
              <article class="item-card">
                <h3>{ $item/Nombre/text() }</h3>
                <p class="item-category">Categoría: { $item/@categoria }</p>
                <div class="item-meta">
                  <span><strong>Fabricante</strong><br/>{ $item/Fabricante/text() }</span>
                  <span><strong>Año</strong><br/>{ $item/AnioLanzamiento/text() }</span>
                  <span><strong>Serial</strong><br/>{ $item/SerialNumber/text() }</span>
                </div>
                <p class="item-value">Valor estimado: <strong>{ concat($item/ValorEstimado/text(), ' ', $item/ValorEstimado/@moneda) }</strong></p>
              </article>
          }
        </div>
      </section>
    </main>
    <footer>
      <p>Consulta 2: Informe de valor para objetos con estado 5.</p>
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
