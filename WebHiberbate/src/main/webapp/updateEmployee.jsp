<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, com.vignan.Employee, com.helper.FactoryProvider, org.hibernate.Session" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Employee</title>
    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>
    <div class="container">
        <h1>Update Employee</h1>

        <h2>List of Employees</h2>
        <table>
            <tr>
                <th>ID</th>
                <th>First Name</th>
                <th>Last Name</th>
            </tr>
            <% 
            try (Session s = FactoryProvider.getFactory().openSession()) {
                List<Employee> employees = s.createQuery("from Employee", Employee.class).list();
                for (Employee employee : employees) {
            %>
            <tr>
                <td><%= employee.getId() %></td>
                <td><%= employee.getFirstName() %></td>
                <td><%= employee.getLastName() %></td>
            </tr>
            <%
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
            %>
        </table>
        
        <h2>Enter Details to Update</h2>
        <form action="updateEmployeeServlet" method="post">
            <label for="id">Employee ID:</label>
            <input type="text" name="id" required>
            
            <label for="firstName">New First Name:</label>
            <input type="text" name="firstName" required>
            
            <label for="lastName">New Last Name:</label>
            <input type="text" name="lastName" required>
            
            <input type="submit" value="Update Employee">
        </form>
        <a href="index.jsp" class="btn btn-primary" style="margin-top: 20px;">Home</a>
    </div>
</body>
</html>