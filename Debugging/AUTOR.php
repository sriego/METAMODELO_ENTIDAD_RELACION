<!DOCTYPE html>
<html>
<head>
	<title>
		AUTOR
	</title>
</head>
<body>
	<style>
		body { background-color: #F0F8FF; font-family: sans-serif; padding: 20px; }
		h1 { color: #93c572;
			 font-family: Verdana;
			 font-size: 24px;
			 text-align: Left;
		}
		form { display: grid; grid-template-columns: max-content 1fr; column-gap: 15px; row-gap: 10px; align-items: center; max-width: 700px; }		form br { display: none; }		label { white-space: nowrap; }		input, select { padding: 5px; min-width: 250px; max-width: 400px; }		.pk {
			text-align: center;
			background-color: rgba(0,0,0,0.03);
		}
		.btn {
			display: inline-block;
			margin: 10px 10px 20px 0;
			padding: 10px 20px;
			background-color: white;
			color: #93c572;
			text-decoration: none;
			border: 2px solid #93c572;
			border-radius: 8px;
			font-weight: bold;
			transition: all 0.3s;
		}
		.btn:hover {
			background-color: #93c572;
			color: white;
		}
		.btn-edit {
			border-color: #2c7be5;
			color: #2c7be5;
		}
		.btn-edit:hover {
			background-color: #2c7be5;
			color: white;
		}
		.btn-delete {
			border-color: #dc3545;
			color: #dc3545;
		}
		.btn-delete:hover {
			background-color: #dc3545;
			color: white;
		}
		.actions {
			white-space: nowrap;
			text-align: center;
		}

	</style>
<?php
if (isset($_GET['delete'])){
    // Lógica de eliminación
    $link = mysqli_connect("localhost", "root", "", "Biblioteca");
    if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
    $whereConditions = array();
    if (isset($_GET['ID_AUTOR'])) {
        $ID_AUTOR = mysqli_real_escape_string($link, $_GET['ID_AUTOR']);
        $whereConditions[] = "ID_AUTOR = '" . $ID_AUTOR . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "DELETE FROM AUTOR WHERE " . $whereClause;
    if(mysqli_query($link, $query)) {
        echo "<h3>Registro eliminado correctamente</h3>";
        echo "<a href='AUTOR.php' class='btn'>VOLVER AL LISTADO</a>";
    } else {
        echo "<h3>Error al eliminar:</h3> " . mysqli_error($link);
    }
    mysqli_close($link);
} elseif (isset($_POST['btnActualizar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA DE DATOS PARA ACTUALIZACIÓN ---

	 // Procesando atributo: NOMBRE
	 $input_NOMBRE = $_POST['varNOMBRE'];
	 if (empty($input_NOMBRE)) {
		 $NOMBRE = "NULL";
	 } else {
		 $clean_NOMBRE = mysqli_real_escape_string($link, $input_NOMBRE);
		 $NOMBRE = "'$clean_NOMBRE'";
	 }

	 // Procesando atributo: NACIONALIDAD
	 $input_NACIONALIDAD = $_POST['varNACIONALIDAD'];
	 if (empty($input_NACIONALIDAD)) {
		 $NACIONALIDAD = "NULL";
	 } else {
		 $clean_NACIONALIDAD = mysqli_real_escape_string($link, $input_NACIONALIDAD);
		 $NACIONALIDAD = "'$clean_NACIONALIDAD'";
	 }
	 $setClauses = array();
	 if(isset($NOMBRE)) {
		 $setClauses[] = "NOMBRE = " . $NOMBRE;
	 }
	 if(isset($NACIONALIDAD)) {
		 $setClauses[] = "NACIONALIDAD = " . $NACIONALIDAD;
	 }
	 $whereConditions = array();
	 $ID_AUTOR = mysqli_real_escape_string($link, $_POST['pk_ID_AUTOR']);
	 $whereConditions[] = "ID_AUTOR = '" . $ID_AUTOR . "'" ;
	 $setClause = implode(', ', $setClauses);
	 $whereClause = implode(' AND ', $whereConditions);

	 // CONSULTA SQL DE ACTUALIZACIÓN
	 $query = "UPDATE AUTOR SET " . $setClause . " WHERE " . $whereClause;
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Registro actualizado correctamente</h3>";
		 echo "<a href='AUTOR.php' class='btn'>VOLVER AL LISTADO</a>";
	 } else {
		 echo "<h3>Error al actualizar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_POST['btnEnviar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA Y LIMPIEZA DE DATOS ---

	 // Procesando atributo: ID_AUTOR
	 $input_ID_AUTOR = $_POST['varID_AUTOR'];
	 if (empty($input_ID_AUTOR)) {
		 $ID_AUTOR = "NULL";
	 } else {
		 $clean_ID_AUTOR = mysqli_real_escape_string($link, $input_ID_AUTOR);
		 $ID_AUTOR = "'$clean_ID_AUTOR'";
	 }

	 // Procesando atributo: NOMBRE
	 $input_NOMBRE = $_POST['varNOMBRE'];
	 if (empty($input_NOMBRE)) {
		 $NOMBRE = "NULL";
	 } else {
		 $clean_NOMBRE = mysqli_real_escape_string($link, $input_NOMBRE);
		 $NOMBRE = "'$clean_NOMBRE'";
	 }

	 // Procesando atributo: NACIONALIDAD
	 $input_NACIONALIDAD = $_POST['varNACIONALIDAD'];
	 if (empty($input_NACIONALIDAD)) {
		 $NACIONALIDAD = "NULL";
	 } else {
		 $clean_NACIONALIDAD = mysqli_real_escape_string($link, $input_NACIONALIDAD);
		 $NACIONALIDAD = "'$clean_NACIONALIDAD'";
	 }

	 // CONSULTA SQL
	 $query = "INSERT INTO AUTOR (ID_AUTOR, NOMBRE, NACIONALIDAD) VALUES ($ID_AUTOR, $NOMBRE, $NACIONALIDAD)";
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Datos insertados correctamente</h3>";
		 echo "<p>Registro creado: " . $ID_AUTOR . "</p>";
		 echo "<a href='' class='btn'>VOLVER AL FORMULARIO</a>";
	 } else {
		 echo "<h3>Error al insertar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_GET['view']) && $_GET['view'] == 'edit') {
    ?>
    <a href='AUTOR.php' class='btn'>VOLVER AL LISTADO</a>
    <h1>EDITAR AUTOR</h1>
    <?php
    $link = mysqli_connect("localhost", "root", "", "Biblioteca");
    if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
    $whereConditions = array();
    if (isset($_GET['ID_AUTOR'])) {
        $ID_AUTOR = mysqli_real_escape_string($link, $_GET['ID_AUTOR']);
        $whereConditions[] = "ID_AUTOR = '" . $ID_AUTOR . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "SELECT * FROM AUTOR WHERE " . $whereClause;
    $result = mysqli_query($link, $query);
    $row = mysqli_fetch_assoc($result);
    mysqli_close($link);
    ?>
<form method="POST" action="">
    <input type="hidden" name="pk_ID_AUTOR" value="<?php echo $row['ID_AUTOR']; ?>">
    <label>ID_AUTOR:</label>
    <input type="text" value="<?php echo $row['ID_AUTOR']; ?>" readonly>
    <br>
    <label>NOMBRE:</label>
    <input type="text" name="varNOMBRE" value="<?php echo $row['NOMBRE']; ?>" >
    <br>
    <label>NACIONALIDAD:</label>
    <input type="text" name="varNACIONALIDAD" value="<?php echo $row['NACIONALIDAD']; ?>" >
    <br>
    <input type="submit" name="btnActualizar" value="ACTUALIZAR" class="btn">
</form>
<?php
} elseif (isset($_GET['view']) && $_GET['view'] == 'form') {
?>
<a href='AUTOR.php' class='btn'>VOLVER AL LISTADO</a>
<h1>AÑADIR AUTOR</h1>
<form method="POST" action="">

<label>ID_AUTOR*:</label> <input name="varID_AUTOR" type="text"required><br>
<label>NOMBRE*:</label> <input name="varNOMBRE" type="text"required><br>
<label>NACIONALIDAD:</label> <input name="varNACIONALIDAD" type="text"><br>
<input type="submit" name="btnEnviar" value="DAR DE ALTA" class="btn">
</form>

<?php
} else {
?>
<h1>AUTOR</h1>
<a href='HOME.php' class='btn'>HOME</a>
<a href='AUTOR.php?view=form' class='btn'>AÑADIR NUEVO</a>
<?php
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
	 $query = "SELECT * FROM AUTOR";
	 $result = mysqli_query($link, $query);
	 if (mysqli_num_rows($result) > 0) {
		 echo "<table style='width:calc(100% - 40px); margin: 0 20px; border-collapse: collapse;'>";
		 echo "<tr>";
		 echo "<th class='pk'>ID_AUTOR</th>";
		 echo "<th style='text-align:center;'>NOMBRE</th>";
		 echo "<th style='text-align:center;'>NACIONALIDAD</th>";
		 echo "<th class='pk'>ACCIONES</th>";
		 echo "</tr>";
		 while($row = mysqli_fetch_assoc($result)) {
			 echo "<tr>";
			 echo "<td class='pk'>" . $row['ID_AUTOR'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['NOMBRE'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['NACIONALIDAD'] . "</td>";
			 $keyParams = "ID_AUTOR=" . urlencode($row['ID_AUTOR']);
			 echo "<td class='actions'>";
			 echo "<a href='?view=edit&" . $keyParams . "' class='btn btn-edit'>EDITAR</a>";
			 echo "<a href='?delete=1&" . $keyParams . "' class='btn btn-delete' onclick=\"return confirm('¿SEGURO QUE QUIERES BORRAR?');\">ELIMINAR</a>";
			 echo "</td>";
			 echo "</tr>";
		 }
		 echo "</table>";
	 } else {
		 echo "<p style='text-align:center'>No hay registros.</p>";
	 }
	 mysqli_close($link);
?>
<?php
}
?>
</body>
</html>
