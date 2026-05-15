<%@ page import="java.sql.*" %>
<%
String user = (String)session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-[#050B14] text-white flex justify-center items-center min-h-screen">

<div class="bg-[#0d1b2a] p-10 rounded-xl w-[400px]">

    <h2 class="text-2xl mb-6 text-center">User Profile</h2>

    <!-- SHOW USER -->
    <p class="text-center mb-4 text-green-400">
        Logged in as: <%= user %>
    </p>

    <!-- UPDATE FORM -->
    <form method="post">

        <input type="text" name="newuser" placeholder="New Username"
            class="text-black p-2 rounded mb-3 w-full">

        <input type="password" name="newpass" placeholder="New Password"
            class="text-black p-2 rounded mb-4 w-full">

        <button type="submit" class="bg-blue-500 px-6 py-2 rounded w-full">
            Update Profile
        </button>
    </form>

    <!-- ? DELETE ACCOUNT -->
    <div class="text-center mt-4">
        <form method="post">
            <button type="submit" name="delete"
                onclick="return confirm('Are you sure to delete account?')"
                class="bg-red-600 px-6 py-2 rounded w-full">
                Delete Account
            </button>
        </form>
    </div>

    <!-- UPLOAD -->
    <div class="text-center mt-4">
        <a href="upload.jsp" class="text-cyan-400">Upload a file</a>
    </div>

    <!-- LOGOUT -->
    <div class="text-center mt-4">
        <a href="logout.jsp" class="text-red-400">Logout</a>
    </div>

<%
String newUser = request.getParameter("newuser");
String newPass = request.getParameter("newpass");
String delete = request.getParameter("delete");

try{
    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/mavi","root","Vicky345@");

    // UPDATE PROFILE
    if(newUser != null && newPass != null && !newUser.equals("") && !newPass.equals("")){
        PreparedStatement ps = con.prepareStatement(
            "UPDATE users SET username=?, password=? WHERE username=?");

        ps.setString(1,newUser);
        ps.setString(2,newPass);
        ps.setString(3,user);

        int x = ps.executeUpdate();

        if(x > 0){
            session.setAttribute("user", newUser);
            out.println("<p style='color:lightgreen;text-align:center;'>Updated Successfully</p>");
        }else{
            out.println("<p style='color:red;text-align:center;'>Update Failed</p>");
        }
    }

    // ? DELETE ACCOUNT
    if(delete != null){
        PreparedStatement ps = con.prepareStatement(
            "DELETE FROM users WHERE username=?");

        ps.setString(1,user);

        int x = ps.executeUpdate();

        if(x > 0){
            session.invalidate();
            response.sendRedirect("login.jsp");
        }else{
            out.println("<p style='color:red;text-align:center;'>Delete Failed</p>");
        }
    }

}catch(Exception e){
    out.println(e);
}
%>

</div>
</body>
</html>