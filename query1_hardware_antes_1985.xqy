xquery version "3.1";

declare namespace file = "http://expath.org/ns/file";
declare variable $input-path external := "C:/Users/DAW1/Desktop/TallerUD06LM/retro_vault.xml";
declare variable $output-path external := "C:/Users/DAW1/Desktop/TallerUD06LM/hardware_antes_1985.html";

let $vault := doc($input-path)/RetroGamingVault
let $items := $vault/Item[@categoria = 'Hardware' and xs:integer(AnioLanzamiento) lt 1985]

let $html :=
<html lang="es">
  <head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Hardware antes de 1985</title>
    <link rel="stylesheet" href="styles.css"/>
  </head>
  <body>
    <header class="site-header">
      <h1>Hardware antes de 1985</h1>
    </header>
    <main>
      <section>
        <h2>Resultados</h2>
        <p>{ count($items) } elementos encontrados.</p>
      </section>
      <section class="category-grid">
        {
          for $item in $items return
            <article class="item-card">
              <h3>{ $item/Nombre/text() }</h3>
              <p><strong>Fabricante:</strong> { $item/Fabricante/text() }</p>
              <p><strong>Año:</strong> { $item/AnioLanzamiento/text() }</p>
              <p><strong>Estado:</strong> { $item/EstadoConservacion/text() } / 5</p>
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
