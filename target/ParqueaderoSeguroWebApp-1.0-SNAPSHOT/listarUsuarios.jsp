<%@page import="java.util.List"%>
<%@page import="com.parqueadero.modelo.Cliente"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Lista de Clientes - ParqueoSeguro</title>
    <style>
        table { width: 80%; border-collapse: collapse; margin: 20px auto; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #1a73e8; color: white; }
        tr:nth-child(even) { background-color: #f2f2f2; }
    </style>
</head>
<body>
    <h2 style="text-align: center;">Clientes Registrados en ParqueoSeguro</h2>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Correo Electrónico</th>
            </tr>
        </thead>
        <tbody>
            <% 
                // ATRAPAMOS LA LISTA QUE ENVIÓ EL SERVLET
                List<Cliente> lista = (List<Cliente>) request.getAttribute("usuarios");
                
                if (lista != null) {
                    for (Cliente c : lista) { 
            %>
                <tr>
                    <td><%= c.getId() %></td>
                    <td><%= c.getNombre() %></td>
                    <td><%= c.getCorreo() %></td>
                </tr>
            <% 
                    } 
                } else {
            %>
                <tr><td colspan="3">No hay clientes registrados.</td></tr>
            <% } %>
        </tbody>
    </table>
    
    <div style="text-align: center;">
        <a href="index.jsp">Volver al Registro</a>
    </div>
</body>
</html>