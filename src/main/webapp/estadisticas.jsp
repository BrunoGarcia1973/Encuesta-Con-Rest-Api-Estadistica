<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>📊 Dashboard Inmobiliaria</title>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-datalabels@2.0.0"></script>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #000000;
            color: #333;
            margin: 0;
            padding: 30px;
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
            color: #e0e0e0;
        }

        /* Contenedor principal flex para alinear las tarjetas */
        .dashboard-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 20px;
            max-width: 800px;
            margin: 0 auto;
        }

        /* Tarjeta de Resumen (El contador total) */
        .summary-card {
            background: #ffffff;
            padding: 20px 40px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            text-align: center;
            border-left: 5px solid #28a745; /* Decoración verde */
            width: 100%;
            box-sizing: border-box;
        }
        .summary-card h3 { margin: 0; color: #7f8c8d; font-size: 16px; font-weight: normal; }
        .summary-card h1 { margin: 10px 0 0 0; color: #2c3e50; font-size: 36px; }

        /* Tarjeta del Gráfico */
        .chart-card {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            width: 100%;
            box-sizing: border-box;
        }

        /* Selector de preguntas estilo moderno */
        .selector-pregunta {
            width: 100%;
            padding: 12px;
            font-size: 16px;
            border-radius: 8px;
            border: 1px solid #ccc;
            margin-bottom: 20px;
            cursor: pointer;
            background-color: #fcfcfc;
        }

        /* Ajuste del tamaño del gráfico para que no ocupe toda la pantalla */
        .canvas-container {
            max-width: 450px;
            margin: 0 auto;
        }
    </style>
</head>
<body>

<div class="header">
    <h2>📊 Panel de Control Gerencial</h2>
    <p>Análisis interactivo de encuestas de satisfacción</p>
</div>

<div class="dashboard-container">

    <div class="summary-card">
        <h3>Total de Encuestas Respondidas</h3>
        <h1 id="totalEncuestas">Cargando...</h1>
    </div>

    <div class="chart-card">

        <select id="selectorPregunta" class="selector-pregunta">
            <option value="P1">1. Experiencia general con la inmobiliaria</option>
            <option value="P2">2. Atención y claridad del asesor</option>
            <option value="P3">3. Proceso de trámites (papeleo)</option>
            <option value="P4">4. Cumplimiento de las condiciones</option>
            <option value="P5">5. Recomendación a un familiar/amigo (NPS)</option>
        </select>

        <div class="canvas-container">
            <canvas id="miGrafico"></canvas>
        </div>

    </div>
</div>

<script>
    // Registramos el plugin de los porcentajes
    Chart.register(ChartDataLabels);

    // Variables Globales (Para no pedirle a la base de datos a cada rato)
    let todosLosDatos = [];
    let graficoInstancia = null; // Guardamos el gráfico actual para poder "destruirlo" al cambiar de pregunta

    // 1. Cuando carga la página, traemos los datos UNA SOLA VEZ
    window.onload = function() {
        fetch('api/respuestas')
            .then(respuesta => respuesta.json())
            .then(datos => {
                todosLosDatos = datos;

                // Calculamos el total de personas (Contamos cuántas veces se respondió la P1)
                const totalPersonas = todosLosDatos.filter(item => item.pregunta === 'P1').length;
                document.getElementById('totalEncuestas').innerText = totalPersonas;

                // Dibujamos el gráfico inicial con la Pregunta 1
                dibujarGrafico('P1');
            })
            .catch(error => console.error("Error al traer los datos:", error));
    };

    // 2. Escuchamos cuando el usuario cambia el menú desplegable
    document.getElementById('selectorPregunta').addEventListener('change', function() {
        dibujarGrafico(this.value); // this.value será 'P1', 'P2', etc.
    });

    // 3. La función mágica que dibuja y calcula todo
    function dibujarGrafico(idPregunta) {

        // A. Filtramos las respuestas de la pregunta seleccionada
        const respuestasFiltradas = todosLosDatos.filter(item => item.pregunta === idPregunta);

        // B. Contamos los votos (Ej: Excelente: 5, Buena: 2)
        const conteo = {};
        respuestasFiltradas.forEach(item => {
            conteo[item.valor] = (conteo[item.valor] || 0) + 1;
        });

        // Si ya existía un gráfico de antes, lo destruimos (sino se superponen y parpadean)
        if (graficoInstancia != null) {
            graficoInstancia.destroy();
        }

        // C. Armamos el gráfico nuevo
        const ctx = document.getElementById('miGrafico').getContext('2d');
        graficoInstancia = new Chart(ctx, {
            type: 'pie',
            data: {
                labels: Object.keys(conteo), // ["Excelente", "Mala"]
                datasets: [{
                    data: Object.values(conteo), // [5, 2]
                    backgroundColor: ['#2ecc71', '#3498db', '#e74c3c', '#f1c40f', '#9b59b6'],
                    borderWidth: 2,
                    borderColor: '#ffffff'
                }]
            },
            options: {
                responsive: true,
                plugins: {
                    legend: { position: 'bottom' }, // Mueve las referencias abajo
                    // CONFIGURACIÓN DE LOS PORCENTAJES ADENTRO DE LA TORTA
                    datalabels: {
                        color: '#ffffff', // Letra blanca
                        font: { weight: 'bold', size: 16 },
                        formatter: (value, context) => {
                            // Value es el número de votos. Sumamos todos para sacar el %
                            let sumaTotal = 0;
                            let datosDelGrafico = context.chart.data.datasets[0].data;
                            datosDelGrafico.forEach(num => { sumaTotal += num; });

                            let porcentaje = (value * 100 / sumaTotal).toFixed(1) + "%";
                            return porcentaje; // Esto es lo que se imprime en la pantalla
                        }
                    }
                }
            }
        });
    }
</script>

</body>
</html>