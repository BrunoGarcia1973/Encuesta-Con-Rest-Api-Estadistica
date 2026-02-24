<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Encuesta de Satisfacción</title>
    <style>
        /* Fondo general de la página */
        body {
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
            background-color: #000000; /* Un gris muy clarito y moderno */
            color: #333;
            margin: 0;
            padding: 40px 15px;
        }

        /* La "Tarjeta" blanca donde va la encuesta */
        .survey-card {
            max-width: 600px;
            margin: 0 auto;
            background: #ffffff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.08); /* Sombra suave */
        }

        /* Títulos */
        .survey-header {
            text-align: center;
            margin-bottom: 30px;
        }
        .survey-header h2 {
            color: #2c3e50;
            margin-bottom: 10px;
        }
        .survey-header p {
            color: #7f8c8d;
            font-size: 15px;
        }

        /* Separador */
        hr {
            border: 0;
            height: 1px;
            background: #e0e0e0;
            margin: 25px 0;
        }

        /* Estilos de las preguntas */
        .question-block {
            margin-bottom: 30px;
        }
        .question-block h3 {
            font-size: 16px;
            color: #34495e;
            margin-bottom: 15px;
            line-height: 1.4;
        }

        /* MAGIA UX: Transformamos los radio buttons en "botones" grandes */
        .option-label {
            display: block;
            padding: 14px 20px;
            margin-bottom: 10px;
            background-color: #fcfcfc;
            border: 2px solid #e8e8e8;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
            transition: all 0.2s ease; /* Transición suave al pasar el mouse */
        }

        /* Efecto Hover: Cuando pasan el mouse */
        .option-label:hover {
            border-color: #3498db;
            background-color: #f0f8ff;
        }

        /* Agrandamos un poquito el circulito del radio */
        .option-label input[type="radio"] {
            margin-right: 12px;
            transform: scale(1.2);
            cursor: pointer;
        }

        /* Botón de Enviar Moderno */
        .submit-btn {
            width: 100%;
            padding: 16px;
            background-color: #3498db; /* Azul profesional */
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 18px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .submit-btn:hover {
            background-color: #2980b9; /* Azul más oscuro al pasar el mouse */
        }
    </style>
</head>
<body>

<div class="survey-card">
    <div class="survey-header">
        <h2>📝 Encuesta de Satisfacción</h2>
        <p>Tu opinión nos ayuda a brindar un mejor servicio. Te tomará menos de un minuto.</p>
    </div>

    <form action="SvEncuesta" method="POST">

        <div class="question-block">
            <h3>1. ¿Cómo calificarías tu experiencia general con nosotros?</h3>
            <label class="option-label">
                <input type="radio" name="P1" value="Excelente" required> Excelente
            </label>
            <label class="option-label">
                <input type="radio" name="P1" value="Muy Buena"> Muy Buena
            </label>
            <label class="option-label">
                <input type="radio" name="P1" value="Buena"> Buena
            </label>
            <label class="option-label">
                <input type="radio" name="P1" value="Mala"> Mala
            </label>
        </div>

        <div class="question-block">
            <h3>2. ¿Cómo evaluarías la atención y claridad de tu asesor?</h3>
            <label class="option-label">
                <input type="radio" name="P2" value="Muy Claro y Atento" required> Muy claro y atento
            </label>
            <label class="option-label">
                <input type="radio" name="P2" value="Normal"> Normal
            </label>
            <label class="option-label">
                <input type="radio" name="P2" value="Falto Comunicacion"> Faltó comunicación
            </label>
        </div>

        <div class="question-block">
            <h3>3. ¿Qué te pareció el proceso de los trámites administrativos?</h3>
            <label class="option-label">
                <input type="radio" name="P3" value="Rapido y Sencillo" required> Rápido y sencillo
            </label>
            <label class="option-label">
                <input type="radio" name="P3" value="Un poco Burocratico"> Un poco burocrático
            </label>
            <label class="option-label">
                <input type="radio" name="P3" value="Muy Complicado"> Muy complicado
            </label>
        </div>

        <div class="question-block">
            <h3>4. ¿El producto/servicio final cumplió con lo prometido?</h3>
            <label class="option-label">
                <input type="radio" name="P4" value="Supero Expectativas" required> Superó mis expectativas
            </label>
            <label class="option-label">
                <input type="radio" name="P4" value="Era lo Esperado"> Era exactamente lo que esperaba
            </label>
            <label class="option-label">
                <input type="radio" name="P4" value="Me Decepciono"> Me decepcionó en algunos aspectos
            </label>
        </div>

        <div class="question-block">
            <h3>5. ¿Nos recomendarías a un familiar o amigo?</h3>
            <label class="option-label">
                <input type="radio" name="P5" value="Si, definitivamente" required> Sí, definitivamente
            </label>
            <label class="option-label">
                <input type="radio" name="P5" value="Lo pensaria"> Lo pensaría
            </label>
            <label class="option-label">
                <input type="radio" name="P5" value="No, para nada"> No, para nada
            </label>
        </div>

        <hr>
        <input type="hidden" name="accion" value="enviarEncuesta">
        <button type="submit" class="submit-btn">Enviar Encuesta</button>

    </form>
</div>

</body>
</html>