<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Movie</title>

<style>
body{
    margin: 0;
    padding: 0;
    background: #000;
    font-family: 'Poppins', sans-serif;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    background-image: linear-gradient(to bottom, #000, #121212);
}

.container {
    width: 450px;
    padding: 35px;
    text-align: center;
    background: #141414;
    border-radius: 12px;
    border: 1px solid #222;
    box-shadow: 0 0 40px rgba(255,0,0,0.2);
}

h1{
    color: #e50914;
    font-size: 28px;
    font-weight: bold;
    margin-bottom: 25px;
}

label{
    display: block;
    color: #fff;
    font-size: 16px;
    text-align: left;
    margin-left: 15px;
    margin-top: 10px;
}

input{
    width: 90%;
    padding: 12px;
    border-radius: 8px;
    border: none;
    outline: none;
    margin-top: 5px;
    margin-bottom: 10px;
    font-size: 16px;
    background: #222;
    color: #fff;
}

button{
    width: 200px;
    padding: 12px;
    border-radius: 30px;
    font-size: 18px;
    background: #e50914;
    border: none;
    color: #fff;
    cursor: pointer;
    font-weight: bold;
    margin-top: 20px;
    transition: 0.3s;
}

button:hover{
    box-shadow: 0 0 20px #e50914;
    transform: scale(1.03);
}
</style>
</head>
<body>
<div class="container">
    <h1>Update Movie</h1>
       <form action="update-movie" method="get">
       <input type="hidden" name="id" value="${movie.id}">
        
        <label>Name</label>
        <input type="text" name="name" value="${movie.name}">

        <label>Genre</label>
        <input type="text" name="genre" value="${movie.genre}">

        <label>Rating</label>
        <input type="number" name="rating" value="${movie.rating}">

        <label>Image URL</label>
        <input type="text" name="image" value="${movie.image}">

        <button type="submit">Update Movie</button>
    </form>
</div>
</body>
</html>
