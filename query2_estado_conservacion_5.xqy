xquery version "3.1";

declare namespace file = "http://expath.org/ns/file";
declare variable $input-path external := "C:/Users/DAW1/Desktop/TallerUD06LM/retro_vault.xml";
declare variable $output-path external := "C:/Users/DAW1/Desktop/TallerUD06LM/estado_conservacion_5.html";

let $vault := doc($input-path)/RetroGamingVault
let $items := $vault/Item[xs:integer(EstadoConservacion) = 5]

let $html :=
<html lang="es">
  <head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Estado 5 - Retro Gaming Vault</title>
    <link rel="stylesheet" href="styles.css"/>
  </head>
  <body>
    <header class="site-header">
      <h1>Estado 5</h1>
    </header>
    <main>
      <section>
        <h2>Lista de conservación máxima</h2>
        <p>{ count($items) } elementos encontrados.</p>
      </section>
      <section class="category-grid">
        {
          for $item in $items return
            <article class="item-card">
              <h3>{ $item/Nombre/text() }</h3>
              <p><strong>Categoría:</strong> { $item/@categoria }</p>
              <p><strong>Fabricante:</strong> { $item/Fabricante/text() }</p>
              <p><strong>Año:</strong> { $item/AnioLanzamiento/text() }</p>
              <p><strong>Serial:</strong> { $item/SerialNumber/text() }</p>
              <p><strong>Valor:</strong> { concat($item/ValorEstimado/text(), ' ', $item/ValorEstimado/@moneda) }</p>
            </article>
        }
      </section>
    </main>
    <footer>
      <p>XML validado con <code>retro_vault.xsd</code>.</p>
    </footer>
  </body>
</html>

return file:write($output-path, serialize($html))
