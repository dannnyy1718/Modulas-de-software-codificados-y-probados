<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro - ParqueoSeguro</title>
    <style>
        body { 
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; 
            margin: 0; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            height: 100vh; 
            background-color: #f4f4f4; 
        }
        .container { 
            background: white; 
            padding: 30px; 
            border-radius: 12px; 
            box-shadow: 0 4px 20px rgba(0,0,0,0.1); 
            max-width: 400px; 
            width: 100%;
        }
        h2 { color: #2c3e50; margin-bottom: 10px; text-align: center; }
        p { color: #7f8c8d; text-align: center; margin-bottom: 20px; }
        label { display: block; margin-top: 15px; font-weight: bold; color: #34495e; }
        input { 
            width: 100%; 
            padding: 12px; 
            margin-top: 5px; 
            border: 1px solid #dcdde1; 
            border-radius: 6px; 
            box-sizing: border-box; 
            font-size: 14px;
        }
        button { 
            background: #27ae60; 
            color: white; 
            padding: 12px; 
            border: none; 
            border-radius: 6px; 
            cursor: pointer; 
            width: 100%; 
            margin-top: 25px; 
            font-size: 16px; 
            font-weight: bold;
            transition: background 0.3s;
        }
        button:hover { background: #219150; }
        .mensaje {
            text-align: center;
            margin-top: 20px;
            padding: 10px;
            border-radius: 6px;
            background-color: #d4edda;
            color: #155724;
            font-size: 14px;
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Registro de Clientes</h2>
    <p>Complete los datos para el sistema <strong>ParqueoSeguro</strong></p>
    
    <hr style="border: 0; border-top: 1px solid #eee;">

    <form action="UsuarioServlet" method="POST">
        <label for="nombre">Nombre Completo:</label>
        <input type="text" id="nombre" name="txtNombre" placeholder="Ej: Danny Diaz" required>

        <label for="correo">Correo Electrónico:</label>
        <input type="email" id="correo" name="txtCorreo" placeholder="danny@ejemplo.com" required>

        <button type="submit">Guardar Cliente</button>
    </form>

    <%-- Este bloque atrapa el mensaje del Servlet cuando el registro es exitoso --%>
    <% if(request.getAttribute("mensaje") != null) { %>
        <div class="mensaje">
            <%= request.getAttribute("mensaje") %>
        </div>
    <% } %>
</div>

</body>
</html>