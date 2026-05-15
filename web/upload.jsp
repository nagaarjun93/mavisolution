<%@ page import="java.nio.file.*" %>
<%
String user = (String)session.getAttribute("user");
if(user == null){
    response.sendRedirect("login.jsp");
}
String status = request.getParameter("status");
String fileName = request.getParameter("name");

String uploadsPath = application.getRealPath("/uploads");
java.util.List<String> uploadedFiles = new java.util.ArrayList<>();
if (uploadsPath != null) {
    java.nio.file.Path uploadsDir = Paths.get(uploadsPath);
    if (Files.exists(uploadsDir) && Files.isDirectory(uploadsDir)) {
        try (java.nio.file.DirectoryStream<java.nio.file.Path> stream = Files.newDirectoryStream(uploadsDir)) {
            for (java.nio.file.Path p : stream) {
                if (Files.isRegularFile(p)) {
                    uploadedFiles.add(p.getFileName().toString());
                }
            }
        } catch (java.io.IOException ignored) {
        }
    }
}
%>
<!DOCTYPE html>
<html>
<head>
    <title>Upload File</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-[#050B14] text-white flex justify-center items-center min-h-screen">
<div class="bg-[#0d1b2a] p-10 rounded-xl w-[420px]">
    <h2 class="text-2xl mb-6 text-center">Upload File</h2>

    <form method="post" action="upload" enctype="multipart/form-data">
        <input type="file" name="file"
            class="text-white p-2 rounded mb-4 w-full bg-[#14233c]" required>

        <button type="submit" class="bg-blue-500 px-6 py-2 rounded w-full">
            Upload
        </button>
    </form>

    <div class="mt-4 text-center">
        <a href="dashboard.jsp" class="text-cyan-400">Back to Dashboard</a>
    </div>

<%
if(status != null){
    switch(status){
        case "success":
            out.println("<p class='text-green-400 text-center mt-4'>Upload successful: " + fileName + "</p>");
            break;
        case "empty":
            out.println("<p class='text-yellow-300 text-center mt-4'>Please choose a file to upload.</p>");
            break;
        case "invalid":
            out.println("<p class='text-red-400 text-center mt-4'>Invalid file selected.</p>");
            break;
        default:
            out.println("<p class='text-red-400 text-center mt-4'>Upload failed. Please try again.</p>");
    }
}
%>

<% if (!uploadedFiles.isEmpty()) { %>
    <div class="mt-6 p-4 bg-[#081827] rounded-lg">
        <h3 class="text-lg mb-3 text-center text-cyan-300">Uploaded files</h3>
        <ul class="list-disc list-inside text-sm text-gray-200">
            <% for (String f : uploadedFiles) { %>
                <li><%= f %></li>
            <% } %>
        </ul>
    </div>
<% } else { %>
    <div class="mt-6 p-4 bg-[#081827] rounded-lg text-center text-gray-400">
        No uploaded files found yet.
    </div>
<% } %>
</div>
</body>
</html>
