<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Calcula tu Viaje</title>
<style>
    body {
        font-family: "Arial", sans-serif;
        background: #0A1A2F;
        padding: 40px;
        display: flex;
        justify-content: center;
        color: #fff;
    }
    .card {
        background: #15304D;
        padding: 25px;
        width: 100%;
        max-width: 480px;
        border-radius: 12px;
        box-shadow: 0 6px 18px rgba(0, 0, 0, 0.4);
    }
    h2 {
        margin: 0 0 15px;
        font-size: 24px;
        font-weight: 600;
        color: #ffffff;
    }
    label {
        font-size: 15px;
        font-weight: 500;
    }
    input {
        width: 100%;
        padding: 12px;
        margin-top: 10px;
        border-radius: 8px;
        border: none;
        outline: none;
        font-size: 16px;
    }
    button {
        margin-top: 20px;
        width: 100%;
        padding: 13px;
        border: none;
        border-radius: 8px;
        background: #0A1A2F;
        color: #ffffff;
        font-size: 17px;
        cursor: pointer;
        font-weight: 600;
        transition: 0.2s ease;
    }
    button:hover {
        background: #091525;
        transform: translateY(-1px);
    }
    .resultado {
        margin-top: 18px;
        font-size: 20px;
        font-weight: bold;
        color: #ffffff;
    }
    .nota {
        margin-top: 12px;
        font-size: 13px;
        color: #D1D7DF;
        line-height: 1.4;
    }
</style>
</head>

<body>

<div class="card">
    <h2>Calcula tu viaje o cotiza tu envío</h2>

    <label for="km">Ingresa los kilómetros de distancia:</label>
    <input type="number" id="km" placeholder="Ejemplo: 120">

    <button onclick="calcularEnvio()">Calcular</button>

    <div id="resultado" class="resultado"></div>

    <p class="nota">*Precio aproximado para estimar el envío de bodegas y oficinas de 20 pies en camión pluma.</p>
</div>

<script>
function calcularEnvio() {
    const km = document.getElementById("km").value;

    if (km === "" || km < 0) {
        document.getElementById("resultado").innerHTML =
            "Por favor ingresa un número de kilómetros válido.";
        return;   }

    const cargaDescarga = 120000;
    const valorKm = 2000;

    const total = cargaDescarga + (km * valorKm);

    document.getElementById("resultado").innerHTML =
        "Costo aproximado de envío: $" + total.toLocaleString("es-CL");
}
</script>

</body>
</html>
