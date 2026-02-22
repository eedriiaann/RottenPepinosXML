<?xml version='1.0' encoding='UTF-8' ?> 
<!-- was: no XML declaration present -->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
    <xsl:output method="html"/>

    <xsl:template match="/">
    <xsl:variable name="numPelicula">P004</xsl:variable>
    <html lang="es-ES">

    <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title><xsl:value-of select="/peliculas/pelicula[@id=$numPelicula]/titulo"/></title>
        <link rel="stylesheet" type="text/css"
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>

        <!-- Aquí se puede linkar la hoja de estilos propia -->
        <link rel="stylesheet" href="../Estilos/css3.css"/>
    </head>

    <body>
        <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.8/dist/umd/popper.min.js"
            integrity="sha384-I7E8VVD/ismYTF4hNIPjVp/Zjvgyol6VFvRkX/vR+Vc4jQkC+hVqc2pM8ODewa9r"
            crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.min.js"
            integrity="sha384-0pUGZvbkm6XF6gxjEnlmuGrJXVbNuzT9qBBavbLwCsOGabYfZo0T0to5eqruptLy"
            crossorigin="anonymous"></script>

        <!-- Nav bar -->
        <header data-bs-theme="dark" class="header">
            <nav class="navbar navbar-expand-lg bg-body-tertiary navegador">
                <div class="container-fluid">
                    <div class="collapse navbar-collapse" id="navbarSupportedContent">
                        <nav class="navbar bg-body-tertiary">
                            <div class="container">
                                <a class="navbar-brand" href="#">
                                    <img src="https://img.icons8.com/m_rounded/512/FFFFFF/home.png" width="30" height="30"/>
                                </a>
                            </div>
                        </nav>
                        <form class="d-flex justify-content-center" role="search" style="width: 65vw;">
                        <input class="form-control me-2 container-fluid" type="search"
                            placeholder="¿Me estas buscando a mi?" aria-label="Search"/>
                        <button class="btn btn-outline-success" type="submit">Buscar</button>
                        </form>
                        <ul class="navbar-nav ms-auto mb-2 mb-lg-0 pe-5 p-3">
                            <li class="nav-item">
                                <button class="btn btn-danger" type="button" data-bs-toggle="modal"
                                    data-bs-target="#exampleModal">
                                    <span class="log-text">Hazte pro+</span>
                                </button>
                                <div class="dropdown btn-group">
                                    <button class="btn btn-log" type="button" data-bs-toggle="modal"
                                        data-bs-target="#exampleModal">
                                        <span class="log-text">Reseña</span>
                                    </button>
                                    <button class="btn btn-log-dropdown dropdown-toggle" type="button"
                                        id="dropdownMenuButton" data-bs-toggle="dropdown" aria-expanded="false">
                                        <span class="dropdown-arrow"></span>
                                    </button>
                                    <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton" data-bs-theme="dark">
                                        <li><a class="dropdown-item" href="#">Crear una nueva lista</a></li>
                                    </ul>
                                </div>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link active" href="#">Películas</a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link active" href="#">Listas</a>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>
        </header>

        <div class="banner">
            <img class="banner">
                <xsl:attribute name="src">
                    <xsl:value-of select="/peliculas/pelicula[@id=$numPelicula]/imagen"/>
                </xsl:attribute>
            </img>
        </div>

        <!-- Información de la película -->
        <div class="container content">
            <div class="row">
                <div class="col-md-4">
                    <img class="img-fluid sticky-poster poster">
                        <xsl:attribute name="src">
                            <xsl:value-of select="/peliculas/pelicula[@id=$numPelicula]/cartel"/>
                        </xsl:attribute>
                    </img>
                </div>
                <div class="col-md-6">
                    <div class="mb-5">
                        <div class="ms-auto mt-0 pt-0 d-flex justify-content-left">
                            <img src="https://cdn-icons-png.flaticon.com/512/5582/5582651.png" width="35" height="35"/>
                            <h3><strong>Pepinómetro: </strong><xsl:value-of select="/peliculas/pelicula[@id=$numPelicula]/valoraciones/pepinometro"/></h3>
                        </div>
                        <div class="ms-auto mt-0 pt-0 d-flex justify-content-left">
                            <img src="https://cdn-icons-png.freepik.com/512/3418/3418886.png" width="35" height="35"/>
                            <h3><strong>Público: </strong><xsl:value-of select="/peliculas/pelicula[@id=$numPelicula]/valoraciones/publico"/></h3>
                        </div>
                    </div>
                    <h1><xsl:value-of select="/peliculas/pelicula[@id=$numPelicula]/titulo"/></h1>
                    <p><strong>Géneros:</strong> 
                        <xsl:for-each select="/peliculas/pelicula[@id=$numPelicula]/generos/genero">
                            <li><xsl:value-of select="."/></li>
                        </xsl:for-each></p>
                    <p><strong>Director: </strong><xsl:value-of select="/peliculas/pelicula[@id=$numPelicula]/director"/></p>
                    <p><strong>Duración: </strong><xsl:value-of select="/peliculas/pelicula[@id=$numPelicula]/duracion"/></p>
                    <p><strong>Fecha de Estreno: </strong><xsl:value-of select="/peliculas/pelicula[@id=$numPelicula]/fecha_estreno"/></p>
                    <p><strong>Idiomas:</strong>
                        <xsl:for-each select="/peliculas/pelicula[@id=$numPelicula]/idiomas/idioma">
                            <li><xsl:value-of select="."/></li>
                        </xsl:for-each>
                    </p>
                    <p><strong>Sinopsis: </strong><xsl:value-of select="/peliculas/pelicula[@id=$numPelicula]/sinopsis"/></p>
                    <p><strong>¿Dónde ver?:</strong></p>
                    <xsl:for-each select="/peliculas/pelicula[@id=$numPelicula]/plataformas/plataforma">
                        <a href="{@url}">
                            <img width="40" height="40" src="{@icon}" alt="Plataforma"/>
                        </a>
                    </xsl:for-each>
                </div>
            </div>
        </div>

        <!-- Cast actores -->
        <div class="container pt-5 mt-4 text-center">
            <h2>Reparto principal</h2>
            <div class="row row-cols-4 p-5">
                <xsl:for-each select="/peliculas/pelicula[@id=$numPelicula]/reparto/actuador">
                    <div class="col">
                        <xsl:variable name="actorId" select="@ref"/>
                        <xsl:variable name="actor" select="/peliculas/actores/actor[@id=$actorId]"/>
                        <div class="card mb-5">
                            <img class="card-img-top">
                                <xsl:attribute name="src">
                                    <xsl:value-of select="$actor/imagen_actor"/>
                                </xsl:attribute>
                            </img>
                            <div class="card-body">
                                <h5 class="card-title"><xsl:value-of select="$actor/nombre"/></h5>
                                <p class="card-text">
                                    <xsl:value-of select="personaje"/>
                                </p>
                            </div>
                        </div>
                    </div>
                </xsl:for-each>
            </div>
        </div>

        <!-- Comentarios -->
        <div class="container mt-4 mb-4">
            <h2>Reseñas</h2>
            <div class="list-group">
                <!-- Comentario -->
                <xsl:for-each select="/peliculas/pelicula[@id=$numPelicula]/comentarios/comentario[@id_comentario]">
                <div class="list-group-item">
                    <div class="d-flex pfp p-1">
                        <img src="https://cdn-icons-png.flaticon.com/512/6522/6522516.png" width="30"
                            height="30"/>
                        <h5 class="mb-1 ps-2"><xsl:value-of select="usuario"/></h5>
                    </div>
                    <div>
                        <p>
                            <strong>
                                <xsl:value-of select="valoracion"/>
                            </strong>
                        </p>
                    </div>
                    <p class="mb-1"><xsl:value-of select="contenido"/></p>
                    <small><xsl:value-of select="fecha"/></small>
                </div>
                </xsl:for-each>
            </div>
        </div>

        <!-- Footer -->
        <footer class="text-center py-4 bg-dark text-white">
            <p> 2025 RottenPepinos. Todos los derechos reservados.</p>
        </footer>

        <!-- Pop up de inicio sesión -->
        <div class="modal fade modal-xl" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel"
            aria-hidden="true" data-bs-theme="dark">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">
                    <div class="modal-header">
                        <h1 class="modal-title fs-5 text-white" id="exampleModalLabel">INICIAR SESIÓN / REGISTRARSE</h1>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <form class="p-5">
                        <div class="container p-5 w-50">
                            <div class="card">
                                <div class="card-body">
                                    <ul class="nav nav-tabs justify-content-center mb-3 nav-linklogin" id="formTabs"
                                        role="tablist">
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link active nav-linklogin" id="login-tab"
                                                data-bs-toggle="tab" data-bs-target="#login" type="button" role="tab"
                                                aria-controls="login" aria-selected="true">Iniciar Sesión</button>
                                        </li>
                                        <li class="nav-item" role="presentation">
                                            <button class="nav-link nav-linklogin" id="register-tab" data-bs-toggle="tab"
                                                data-bs-target="#register" type="button" role="tab" aria-controls="register"
                                                aria-selected="false">Registrarse</button>
                                        </li>
                                    </ul>
                                    <div class="tab-content" id="formTabsContent">
                                        <div class="tab-pane fade show active" id="login" role="tabpanel"
                                            aria-labelledby="login-tab">
                                            <form>
                                                <div class="mb-3">
                                                    <label for="loginEmail" class="form-label">Correo Electrónico</label>
                                                    <input type="email" class="form-control" id="loginEmail"
                                                        placeholder="Correo electrónico" tabindex="1"/>
                                                </div>
                                                <div class="mb-3">
                                                    <label for="loginPassword" class="form-label">Contraseña</label>
                                                    <input type="password" class="form-control" id="loginPassword"
                                                        placeholder="Contraseña" tabindex="2"/>
                                                </div>
                                                <button type="submit" class="btn btn-secondary w-50" tabindex="3">Iniciar
                                                    Sesión</button>
                                            </form>
                                        </div>
                                        <div class="tab-pane fade" id="register" role="tabpanel"
                                            aria-labelledby="register-tab">
                                            <form>
                                                <div class="mb-3">
                                                    <label for="registerName" class="form-label">Nombre</label>
                                                    <input type="text" class="form-control" id="registerName"
                                                        placeholder="Nombre" tabindex="1"/>
                                                </div>
                                                <div class="mb-3">
                                                    <label for="registerEmail" class="form-label">Correo Electrónico</label>
                                                    <input type="email" class="form-control" id="registerEmail"
                                                        placeholder="Correo electrónico" tabindex="2"/>
                                                </div>
                                                <div class="mb-3">
                                                    <label for="registerPassword" class="form-label">Contraseña</label>
                                                    <input type="password" class="form-control" id="registerPassword"
                                                        placeholder="Contraseña" tabindex="4"/>
                                                </div>
                                                <div class="mb-3">
                                                    <label for="registerPassword" class="form-label">Confirmar
                                                        contraseña</label>
                                                    <input type="password" class="form-control" id="registerPassword"
                                                        placeholder="Confirmar contraseña" tabindex="5"/>
                                                </div>
                                                <div class="mb-3">
                                                    <input class="form-check-input" type="checkbox" id="inlineCheckbox1"
                                                        tabindex="6"/>
                                                    <label class="form-check-label link" for="inlineCheckbox1">Si, acepto
                                                        los <a href="#">terminos y condiciones</a> de PelisPros </label>
                                                    <br/>
                                                    <input class="form-check-input" type="checkbox" id="inlineCheckbox1"
                                                        tabindex="7"/>
                                                    <label class="form-check-label" for="inlineCheckbox1">Si, quiero recibir
                                                        ofertas y actualizaciones via email</label>
                                                </div>
                                                <button type="submit" class="btn btn-secondary w-50"
                                                    tabindex="8">Registrarse</button>
                                            </form>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>


    </body>

    </html>
    </xsl:template>

</xsl:stylesheet>
