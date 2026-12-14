<!DOCTYPE html>
<html>
<head>
	<title>
		SOCIA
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
    if (isset($_GET['DOCUMENTO_IDENTIDAD'])) {
        $DOCUMENTO_IDENTIDAD = mysqli_real_escape_string($link, $_GET['DOCUMENTO_IDENTIDAD']);
        $whereConditions[] = "DOCUMENTO_IDENTIDAD = '" . $DOCUMENTO_IDENTIDAD . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "DELETE FROM SOCIA WHERE " . $whereClause;
    if(mysqli_query($link, $query)) {
        echo "<h3>Registro eliminado correctamente</h3>";
        echo "<a href='SOCIA.php' class='btn'>VOLVER AL LISTADO</a>";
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

	 // Procesando atributo: APELLIDOS
	 $input_APELLIDOS = $_POST['varAPELLIDOS'];
	 if (empty($input_APELLIDOS)) {
		 $APELLIDOS = "NULL";
	 } else {
		 $clean_APELLIDOS = mysqli_real_escape_string($link, $input_APELLIDOS);
		 $APELLIDOS = "'$clean_APELLIDOS'";
	 }

	 // Procesando atributo: FECHA_NACIMIENTO
	 $FECHA_NACIMIENTO = "'" . $_POST['varFECHA_NACIMIENTO'] . "'";

	 // Procesando atributo: TELEFONO
	 $input_TELEFONO = $_POST['varTELEFONO'];
	 if (empty($input_TELEFONO)) {
		 $TELEFONO = 0;
	 } else {
		 $TELEFONO = "'" . $input_TELEFONO . "'";
	 }

	 // Procesando atributo: EMAIL
	 $input_EMAIL = $_POST['varEMAIL'];
	 if (empty($input_EMAIL)) {
		 $EMAIL = "NULL";
	 } else {
		 $clean_EMAIL = mysqli_real_escape_string($link, $input_EMAIL);
		 $EMAIL = "'$clean_EMAIL'";
	 }
	 $setClauses = array();
	 if(isset($NOMBRE)) {
		 $setClauses[] = "NOMBRE = " . $NOMBRE;
	 }
	 if(isset($APELLIDOS)) {
		 $setClauses[] = "APELLIDOS = " . $APELLIDOS;
	 }
	 if(isset($FECHA_NACIMIENTO)) {
		 $setClauses[] = "FECHA_NACIMIENTO = " . $FECHA_NACIMIENTO;
	 }
	 if(isset($TELEFONO)) {
		 $setClauses[] = "TELEFONO = " . $TELEFONO;
	 }
	 if(isset($EMAIL)) {
		 $setClauses[] = "EMAIL = " . $EMAIL;
	 }
	 $whereConditions = array();
	 $DOCUMENTO_IDENTIDAD = mysqli_real_escape_string($link, $_POST['pk_DOCUMENTO_IDENTIDAD']);
	 $whereConditions[] = "DOCUMENTO_IDENTIDAD = '" . $DOCUMENTO_IDENTIDAD . "'" ;
	 $setClause = implode(', ', $setClauses);
	 $whereClause = implode(' AND ', $whereConditions);

	 // CONSULTA SQL DE ACTUALIZACIÓN
	 $query = "UPDATE SOCIA SET " . $setClause . " WHERE " . $whereClause;
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Registro actualizado correctamente</h3>";
		 echo "<a href='SOCIA.php' class='btn'>VOLVER AL LISTADO</a>";
	 } else {
		 echo "<h3>Error al actualizar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_POST['btnEnviar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA Y LIMPIEZA DE DATOS ---

	 // Procesando atributo: DOCUMENTO_IDENTIDAD
	 $input_DOCUMENTO_IDENTIDAD = $_POST['varDOCUMENTO_IDENTIDAD'];
	 if (empty($input_DOCUMENTO_IDENTIDAD)) {
		 $DOCUMENTO_IDENTIDAD = "NULL";
	 } else {
		 $clean_DOCUMENTO_IDENTIDAD = mysqli_real_escape_string($link, $input_DOCUMENTO_IDENTIDAD);
		 $DOCUMENTO_IDENTIDAD = "'$clean_DOCUMENTO_IDENTIDAD'";
	 }

	 // Procesando atributo: NOMBRE
	 $input_NOMBRE = $_POST['varNOMBRE'];
	 if (empty($input_NOMBRE)) {
		 $NOMBRE = "NULL";
	 } else {
		 $clean_NOMBRE = mysqli_real_escape_string($link, $input_NOMBRE);
		 $NOMBRE = "'$clean_NOMBRE'";
	 }

	 // Procesando atributo: APELLIDOS
	 $input_APELLIDOS = $_POST['varAPELLIDOS'];
	 if (empty($input_APELLIDOS)) {
		 $APELLIDOS = "NULL";
	 } else {
		 $clean_APELLIDOS = mysqli_real_escape_string($link, $input_APELLIDOS);
		 $APELLIDOS = "'$clean_APELLIDOS'";
	 }

	 // Procesando atributo: FECHA_NACIMIENTO
	 $FECHA_NACIMIENTO = "'" . $_POST['varFECHA_NACIMIENTO'] . "'";

	 // Procesando atributo: TELEFONO
	 $input_TELEFONO = $_POST['varTELEFONO'];
	 if (empty($input_TELEFONO)) {
		 $TELEFONO = 0;
	 } else {
		 $TELEFONO = "'" . $input_TELEFONO . "'";
	 }

	 // Procesando atributo: EMAIL
	 $input_EMAIL = $_POST['varEMAIL'];
	 if (empty($input_EMAIL)) {
		 $EMAIL = "NULL";
	 } else {
		 $clean_EMAIL = mysqli_real_escape_string($link, $input_EMAIL);
		 $EMAIL = "'$clean_EMAIL'";
	 }

	 // CONSULTA SQL
	 $query = "INSERT INTO SOCIA (DOCUMENTO_IDENTIDAD, NOMBRE, APELLIDOS, FECHA_NACIMIENTO, TELEFONO, EMAIL) VALUES ($DOCUMENTO_IDENTIDAD, $NOMBRE, $APELLIDOS, $FECHA_NACIMIENTO, $TELEFONO, $EMAIL)";
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Datos insertados correctamente</h3>";
		 echo "<p>Registro creado: " . $DOCUMENTO_IDENTIDAD . "</p>";
		 echo "<a href='' class='btn'>VOLVER AL FORMULARIO</a>";
	 } else {
		 echo "<h3>Error al insertar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_GET['view']) && $_GET['view'] == 'edit') {
    ?>
    <a href='SOCIA.php' class='btn'>VOLVER AL LISTADO</a>
    <h1>EDITAR SOCIA</h1>
    <?php
    $link = mysqli_connect("localhost", "root", "", "Biblioteca");
    if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
    $whereConditions = array();
    if (isset($_GET['DOCUMENTO_IDENTIDAD'])) {
        $DOCUMENTO_IDENTIDAD = mysqli_real_escape_string($link, $_GET['DOCUMENTO_IDENTIDAD']);
        $whereConditions[] = "DOCUMENTO_IDENTIDAD = '" . $DOCUMENTO_IDENTIDAD . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "SELECT * FROM SOCIA WHERE " . $whereClause;
    $result = mysqli_query($link, $query);
    $row = mysqli_fetch_assoc($result);
    mysqli_close($link);
    ?>
<form method="POST" action="">
    <input type="hidden" name="pk_DOCUMENTO_IDENTIDAD" value="<?php echo $row['DOCUMENTO_IDENTIDAD']; ?>">
    <label>DOCUMENTO_IDENTIDAD:</label>
    <input type="text" value="<?php echo $row['DOCUMENTO_IDENTIDAD']; ?>" readonly>
    <br>
    <label>NOMBRE:</label>
    <input type="text" name="varNOMBRE" value="<?php echo $row['NOMBRE']; ?>" >
    <br>
    <label>APELLIDOS:</label>
    <input type="text" name="varAPELLIDOS" value="<?php echo $row['APELLIDOS']; ?>" >
    <br>
    <label>FECHA_NACIMIENTO:</label>
    <input type="date" name="varFECHA_NACIMIENTO" value="<?php echo $row['FECHA_NACIMIENTO']; ?>"  min="01/01/1900 0:00:00" max="01/01/2008 0:00:00">
    <br>
    <label>TELEFONO:</label>
    <input type="number" name="varTELEFONO" value="<?php echo $row['TELEFONO']; ?>" >
    <br>
    <label>EMAIL:</label>
    <input type="text" name="varEMAIL" value="<?php echo $row['EMAIL']; ?>" >
    <br>
    <input type="submit" name="btnActualizar" value="ACTUALIZAR" class="btn">
</form>
<?php
} elseif (isset($_GET['view']) && $_GET['view'] == 'form') {
?>
<a href='SOCIA.php' class='btn'>VOLVER AL LISTADO</a>
<h1>AÑADIR SOCIA</h1>
<form method="POST" action="">

<label>DOCUMENTO_IDENTIDAD*:</label> <input name="varDOCUMENTO_IDENTIDAD" type="text"required><br>
<label>NOMBRE*:</label> <input name="varNOMBRE" type="text"required><br>
<label>APELLIDOS:</label> <input name="varAPELLIDOS" type="text"><br>
<label>FECHA_NACIMIENTO*:</label> <input name="varFECHA_NACIMIENTO" type="date" min="01/01/1900 0:00:00" max="01/01/2008 0:00:00"required><br>
<label>TELEFONO:</label> <input name="varTELEFONO" type="number"><br>
<label>EMAIL:</label> <input name="varEMAIL" type="text"><br>
<input type="submit" name="btnEnviar" value="DAR DE ALTA" class="btn">
</form>

<?php
} else {
?>
<h1>SOCIA</h1>
<a href='HOME.php' class='btn'>HOME</a>
<a href='SOCIA.php?view=form' class='btn'>AÑADIR NUEVO</a>
<?php
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
	 $query = "SELECT * FROM SOCIA";
	 $result = mysqli_query($link, $query);
	 if (mysqli_num_rows($result) > 0) {
		 echo "<table style='width:calc(100% - 40px); margin: 0 20px; border-collapse: collapse;'>";
		 echo "<tr>";
		 echo "<th class='pk'>DOCUMENTO_IDENTIDAD</th>";
		 echo "<th style='text-align:center;'>NOMBRE</th>";
		 echo "<th style='text-align:center;'>APELLIDOS</th>";
		 echo "<th style='text-align:center;'>FECHA_NACIMIENTO</th>";
		 echo "<th style='text-align:center;'>TELEFONO</th>";
		 echo "<th style='text-align:center;'>EMAIL</th>";
		 echo "<th class='pk'>ACCIONES</th>";
		 echo "</tr>";
		 while($row = mysqli_fetch_assoc($result)) {
			 echo "<tr>";
			 echo "<td class='pk'>" . $row['DOCUMENTO_IDENTIDAD'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['NOMBRE'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['APELLIDOS'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['FECHA_NACIMIENTO'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['TELEFONO'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['EMAIL'] . "</td>";
			 $keyParams = "DOCUMENTO_IDENTIDAD=" . urlencode($row['DOCUMENTO_IDENTIDAD']);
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
