<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>¡Encuesta Enviada!</title>
    <style>
        /* Mismo fondo gris clarito */
        body {
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            background-color: #000000;
            color: #333;
            margin: 0;
            padding: 0;
            display: flex;         /* MAGIA CSS: Esto centra todo... */
            justify-content: center; /* ...horizontalmente... */
            align-items: center;     /* ...y verticalmente en la pantalla! */
            height: 100vh;
        }

        /* La tarjeta blanca, igual que en el index */
        .success-card {
            background: #ffffff;
            padding: 50px 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08);
            text-align: center;
            max-width: 450px;
            width: 90%;
        }

        /* Icono gigante */
        .success-icon {
            font-size: 70px;
            margin-bottom: 20px;
        }

        /* Textos */
        h2 {
            color: #2c3e50;
            margin-bottom: 15px;
            font-size: 24px;
        }
        p {
            color: #7f8c8d;
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 30px;
        }

        /* Botón de volver (Verde de éxito) */
        .back-btn {
            display: inline-block;
            padding: 14px 28px;
            background-color: #28a745;
            color: white;
            text-decoration: none; /* Le saca la rayita de abajo al link */
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            transition: background-color 0.3s;
        }
        .back-btn:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>

<div class="success-card">
    <div class="success-icon">✅</div>
    <h2>¡Gracias por tu tiempo!</h2>
    <p>Tus respuestas han sido guardadas con éxito. Valoramos mucho tu opinión para seguir mejorando nuestro servicio cada día.</p>

    <a href="index.jsp" class="back-btn">Volver al Inicio</a>
</div>

</body>
</html>