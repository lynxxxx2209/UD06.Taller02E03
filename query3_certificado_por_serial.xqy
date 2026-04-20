xquery version "3.1";

declare namespace file = "http://expath.org/ns/file";
declare variable $input-path external := "C:/Users/DAW1/Desktop/TallerUD06LM/retro_vault.xml";
declare variable $serial external := "SN-000001#MA";
declare variable $output-path external := "C:/Users/DAW1/Desktop/TallerUD06LM/certificado_SN-000001-MA.html";

let $vault := doc($input-path)/RetroGamingVault
let $item := $vault/Item[SerialNumber = $serial]

let $content :=
  if (empty($item)) then
    <section>
      <h2>Certificado no encontrado</h2>
      <p>No existe un ítem con el Serial Number <strong>{ $serial }</strong>.</p>
    </section>
  else
    (
      <section>
        <h2>Certificado de autenticidad</h2>
        <p>Detalle del ítem con serial <strong>{ $serial }</strong>.</p>
      </section>,
      <article class="item-card">
        <h2>{ $item/Nombre/text() }</h2>
        <p><strong>Categoría:</strong> { $item/@categoria }</p>
        <p><strong>Fabricante:</strong> { $item/Fabricante/text() }</p>
        <p><strong>Año:</strong> { $item/AnioLanzamiento/text() }</p>
        <p><strong>Estado:</strong> { $item/EstadoConservacion/text() } / 5</p>
        <p><strong>Serial:</strong> { $item/SerialNumber/text() }</p>
        <p><strong>Valor:</strong> { concat($item/ValorEstimado/text(), ' ', $item/ValorEstimado/@moneda) }</p>
      </article>
    )

let $html :=
<html lang="es">
  <head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Certificado { $serial }</title>
    <link rel="stylesheet" href="styles.css"/>
  </head>
  <body>
    <header class="site-header">
      <h1>Certificado por Serial</h1>
    </header>
    <main>
      { $content }
    </main>
    <footer>
      <p>XML validado con <code>retro_vault.xsd</code>.</p>
    </footer>
  </body>
</html>

return file:write($output-path, serialize($html))
