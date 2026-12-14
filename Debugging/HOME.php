<!DOCTYPE html>
<html>
<head>
	<title>Inicio - Gestión BD</title>
	<style>
		body { background-color: #F0F8FF; font-family: Verdana, sans-serif; padding: 40px; text-align: center; }
		h1 { color: #93c572; margin-bottom: 40px; }
		.container { max-width: 800px; margin: 0 auto; }
		.btn {
			display: block;
			width: 80%;
			max-width: 400px;
			margin: 15px auto;
			padding: 15px;
			background-color: white;
			color: #93c572;
			text-decoration: none;
			border: 2px solid #93c572;
			border-radius: 8px;
			font-size: 18px;
			font-weight: bold;
			transition: all 0.3s;
		}
		.btn:hover {
			background-color: #93c572;
			color: white;
			cursor: pointer;
		}
		h2 { color: #555; margin-top: 30px; border-bottom: 1px solid #ccc; padding-bottom: 10px; }
	</style>
</head>
<body>
	<div class='container'>
		<h1>Gestión de Biblioteca Municipal</h1>
		<h2>Gestión de Entidades</h2>
		<a href='LIBRO.php' class='btn'>Gestionar LIBRO</a>
		<a href='SOCIA.php' class='btn'>Gestionar SOCIA</a>
		<a href='EJEMPLAR.php' class='btn'>Gestionar EJEMPLAR</a>
		<a href='AUTOR.php' class='btn'>Gestionar AUTOR</a>
		<h2>Gestión de Relaciones</h2>
		<a href='ALQUILA.php' class='btn'>Gestionar SOCIA ALQUILA EJEMPLAR</a>
		<a href='ESCRIBE.php' class='btn'>Gestionar AUTOR ESCRIBE LIBRO</a>
	</div>
</body>
</html>
