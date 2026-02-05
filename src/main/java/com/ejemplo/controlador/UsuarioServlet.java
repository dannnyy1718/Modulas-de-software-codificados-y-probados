package com.ejemplo.controlador; // Asegúrate de que este sea el nombre real de tu paquete

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "UsuarioServlet", urlPatterns = {"/UsuarioServlet"})
public class UsuarioServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Atrapamos los datos del formulario
        String nombre = request.getParameter("txtNombre");
        String correo = request.getParameter("txtCorreo");

        // Imprimimos en consola para verificar
        System.out.println("Cliente recibido: " + nombre + " - " + correo);

        // Enviamos respuesta al JSP
        request.setAttribute("mensaje", "¡Cliente " + nombre + " registrado!");
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirigir al formulario si intentan entrar por URL
        response.sendRedirect("index.jsp");
    }
}