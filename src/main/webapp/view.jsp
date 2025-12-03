<%@ page isELIgnored = "false" %>
<%@page import="movie.Movie"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<title>Movies</title>

<style>
body{
    background: #000;
    color: #fff;
    font-family: Poppins;
}
h1{
    color: #e50914;
    text-align: center;
}

table{
    width: 90%;
    margin: auto;
    border-collapse: collapse;
    background: #141414;
}

th, td{
    padding: 12px;
    border-bottom: 1px solid #333;
    text-align: center;
    font-size: 16px;
}

th{
    background: #e50914;
    color: #fff;
}

img{
    border-radius: 5px;
}

button{
    padding: 8px 15px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    color: #fff;
    background: #e50914;
    transition: 0.3s;
}

button:hover{
    background: #b20710;
}

.action-buttons{
    display: flex;
    gap: 10px;
    justify-content: center;
}

form{
    display: inline;
}
</style>

</head>

<body>
<div align="center">
	<h1>Movies</h1>
	<h3>${message}</h3>

	<table>
		<tr>
			<th>Name</th>
			<th>Image</th>
			<th>Genre</th>
			<th>Rating</th>
			<th>Actions</th>
		</tr>
		
			<%
				List<Movie> movies =(List<Movie>) request.getAttribute("movies");
				for(Movie movie : movies){
			%>
			<tr>	
				<td><%=movie.getName()%></td>
				<td><img src="<%=movie.getImage()%>" height="180" width="280"></td>
				<td><%=movie.getGenre()%></td>
				<td><%=movie.getRating()%></td>

				<td>
					<div class="action-buttons">
						<a href="edit?id=<%= movie.getId() %>">
							<button>Edit</button>
						</a>

						<form action="delete">
						    <input type="hidden" name="id" value="<%=movie.getId() %>">
							<button>Delete</button>
						</form>
					</div>
				</td>
			</tr>
			<%} %>
	</table>
</div>
</body>
</html>
