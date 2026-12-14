<!DOCTYPE html>
<html>
<head>
	<title>
		EJEMPLAR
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
    if (isset($_GET['CODIGO_BIBLIOTECA'])) {
        $CODIGO_BIBLIOTECA = mysqli_real_escape_string($link, $_GET['CODIGO_BIBLIOTECA']);
        $whereConditions[] = "CODIGO_BIBLIOTECA = '" . $CODIGO_BIBLIOTECA . "'" ;
    }
    if (isset($_GET['ISBN'])) {
        $ISBN = mysqli_real_escape_string($link, $_GET['ISBN']);
        $whereConditions[] = "ISBN = '" . $ISBN . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "DELETE FROM EJEMPLAR WHERE " . $whereClause;
    if(mysqli_query($link, $query)) {
        echo "<h3>Registro eliminado correctamente</h3>";
        echo "<a href='EJEMPLAR.php' class='btn'>VOLVER AL LISTADO</a>";
    } else {
        echo "<h3>Error al eliminar:</h3> " . mysqli_error($link);
    }
    mysqli_close($link);
} elseif (isset($_POST['btnActualizar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA DE DATOS PARA ACTUALIZACIÓN ---

	 // Procesando atributo: ESTADO
	 $input_ESTADO = $_POST['varESTADO'];
	 if (empty($input_ESTADO)) {
		 $ESTADO = "NULL";
	 } else {
		 $clean_ESTADO = mysqli_real_escape_string($link, $input_ESTADO);
		 $ESTADO = "'$clean_ESTADO'";
	 }
	 $setClauses = array();
	 if(isset($ESTADO)) {
		 $setClauses[] = "ESTADO = " . $ESTADO;
	 }
	 $whereConditions = array();
	 $CODIGO_BIBLIOTECA = mysqli_real_escape_string($link, $_POST['pk_CODIGO_BIBLIOTECA']);
	 $whereConditions[] = "CODIGO_BIBLIOTECA = '" . $CODIGO_BIBLIOTECA . "'" ;
	 $ISBN = mysqli_real_escape_string($link, $_POST['pk_ISBN']);
	 $whereConditions[] = "ISBN = '" . $ISBN . "'" ;
	 $setClause = implode(', ', $setClauses);
	 $whereClause = implode(' AND ', $whereConditions);

	 // CONSULTA SQL DE ACTUALIZACIÓN
	 $query = "UPDATE EJEMPLAR SET " . $setClause . " WHERE " . $whereClause;
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Registro actualizado correctamente</h3>";
		 echo "<a href='EJEMPLAR.php' class='btn'>VOLVER AL LISTADO</a>";
	 } else {
		 echo "<h3>Error al actualizar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_POST['btnEnviar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA Y LIMPIEZA DE DATOS ---

	 // Procesando atributo: CODIGO_BIBLIOTECA
	 $input_CODIGO_BIBLIOTECA = $_POST['varCODIGO_BIBLIOTECA'];
	 if (empty($input_CODIGO_BIBLIOTECA)) {
		 $CODIGO_BIBLIOTECA = "NULL";
	 } else {
		 $clean_CODIGO_BIBLIOTECA = mysqli_real_escape_string($link, $input_CODIGO_BIBLIOTECA);
		 $CODIGO_BIBLIOTECA = "'$clean_CODIGO_BIBLIOTECA'";
	 }

	 // Procesando atributo: ISBN
	 $input_ISBN = $_POST['varISBN'];
	 if (empty($input_ISBN)) {
		 $ISBN = "NULL";
	 } else {
		 $clean_ISBN = mysqli_real_escape_string($link, $input_ISBN);
		 $ISBN = "'$clean_ISBN'";
	 }

	 // Procesando atributo: ESTADO
	 $input_ESTADO = $_POST['varESTADO'];
	 if (empty($input_ESTADO)) {
		 $ESTADO = "NULL";
	 } else {
		 $clean_ESTADO = mysqli_real_escape_string($link, $input_ESTADO);
		 $ESTADO = "'$clean_ESTADO'";
	 }

	 // CONSULTA SQL
	 $query = "INSERT INTO EJEMPLAR (CODIGO_BIBLIOTECA, ISBN, ESTADO) VALUES ($CODIGO_BIBLIOTECA, $ISBN, $ESTADO)";
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Datos insertados correctamente</h3>";
		 echo "<p>Registro creado: " . $CODIGO_BIBLIOTECA . " - " . $ISBN . "</p>";
		 echo "<a href='' class='btn'>VOLVER AL FORMULARIO</a>";
	 } else {
		 echo "<h3>Error al insertar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_GET['view']) && $_GET['view'] == 'edit') {
    ?>
    <a href='EJEMPLAR.php' class='btn'>VOLVER AL LISTADO</a>
    <h1>EDITAR EJEMPLAR</h1>
    <?php
    $link = mysqli_connect("localhost", "root", "", "Biblioteca");
    if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
    $whereConditions = array();
    if (isset($_GET['CODIGO_BIBLIOTECA'])) {
        $CODIGO_BIBLIOTECA = mysqli_real_escape_string($link, $_GET['CODIGO_BIBLIOTECA']);
        $whereConditions[] = "CODIGO_BIBLIOTECA = '" . $CODIGO_BIBLIOTECA . "'" ;
    }
    if (isset($_GET['ISBN'])) {
        $ISBN = mysqli_real_escape_string($link, $_GET['ISBN']);
        $whereConditions[] = "ISBN = '" . $ISBN . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "SELECT * FROM EJEMPLAR WHERE " . $whereClause;
    $result = mysqli_query($link, $query);
    $row = mysqli_fetch_assoc($result);
    mysqli_close($link);
    ?>
<form method="POST" action="">
    <input type="hidden" name="pk_CODIGO_BIBLIOTECA" value="<?php echo $row['CODIGO_BIBLIOTECA']; ?>">
    <input type="hidden" name="pk_ISBN" value="<?php echo $row['ISBN']; ?>">
    <label>CODIGO_BIBLIOTECA:</label>
    <input type="text" value="<?php echo $row['CODIGO_BIBLIOTECA']; ?>" readonly>
    <br>
    <label>ISBN:</label>
    <input type="text" value="<?php echo $row['ISBN']; ?>" readonly>
    <br>
    <label>ESTADO:</label>
    <?php
    $currentValue = $row['ESTADO'];
    $enumValues = array('Nuevo', 'Bueno', 'Deteriorado', 'Roto');
    echo '<select name="varESTADO">';
    foreach($enumValues as $value) {
        $selected = ($value == $currentValue) ? 'selected' : '';
        echo "<option value='$value' $selected>$value</option>";
    }
    echo '</select>';
    ?>
    <br>
    <input type="submit" name="btnActualizar" value="ACTUALIZAR" class="btn">
</form>
<?php
} elseif (isset($_GET['view']) && $_GET['view'] == 'form') {
?>
<a href='EJEMPLAR.php' class='btn'>VOLVER AL LISTADO</a>
<h1>AÑADIR EJEMPLAR</h1>
<form method="POST" action="">

<label>CODIGO_BIBLIOTECA*:</label> <input name="varCODIGO_BIBLIOTECA" type="text"required><br>
<label>ISBN*:</label> <input name="varISBN" type="text"required><br>
<label style="color: #6abce2; font-family: Comic sans; font-size: 14px; ">ESTADO:</label><select name="varESTADO" required>
	<option value="Nuevo">Nuevo</option>
	<option value="Bueno">Bueno</option>
	<option value="Deteriorado">Deteriorado</option>
	<option value="Roto">Roto</option>
</select><br>
<input type="submit" name="btnEnviar" value="DAR DE ALTA" class="btn">
</form>

<?php
} else {
?>
<h1>EJEMPLAR</h1>
<a href='HOME.php' class='btn'>HOME</a>
<a href='EJEMPLAR.php?view=form' class='btn'>AÑADIR NUEVO</a>
<?php
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
	 $query = "SELECT * FROM EJEMPLAR";
	 $result = mysqli_query($link, $query);
	 if (mysqli_num_rows($result) > 0) {
		 echo "<table style='width:calc(100% - 40px); margin: 0 20px; border-collapse: collapse;'>";
		 echo "<tr>";
		 echo "<th class='pk'>CODIGO_BIBLIOTECA</th>";
		 echo "<th class='pk'>ISBN</th>";
		 echo "<th style='text-align:center;color:#6abce2;font-family:Comic sans;font-size:14px;'>ESTADO</th>";
		 echo "<th class='pk'>ACCIONES</th>";
		 echo "</tr>";
		 while($row = mysqli_fetch_assoc($result)) {
			 echo "<tr>";
			 echo "<td class='pk'>" . $row['CODIGO_BIBLIOTECA'] . "</td>";
			 echo "<td class='pk'>" . $row['ISBN'] . "</td>";
			 echo "<td style='text-align:center;color:#6abce2;font-family:Comic sans;font-size:14px;'>" . $row['ESTADO'] . "</td>";
			 $keyParams = "CODIGO_BIBLIOTECA=" . urlencode($row['CODIGO_BIBLIOTECA']) . "&" . "ISBN=" . urlencode($row['ISBN']);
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
