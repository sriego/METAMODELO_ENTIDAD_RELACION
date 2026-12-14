<!DOCTYPE html>
<html>
<head>
	<title>
		ALQUILA
	</title>
</head>
<body>
	<style>
		body { background-color: #F0F8FF; font-family: sans-serif; padding: 20px; }
		h1 {
			 color: #93c572;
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
    $link = mysqli_connect("localhost", "root", "", "Biblioteca");
    if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
    $whereConditions = array();
    if (isset($_GET['FECHA_INICIO'])) {
        $FECHA_INICIO = mysqli_real_escape_string($link, $_GET['FECHA_INICIO']);
        $whereConditions[] = "FECHA_INICIO = '" . $FECHA_INICIO . "'" ;
    }
    if (isset($_GET['FECHA_FIN'])) {
        $FECHA_FIN = mysqli_real_escape_string($link, $_GET['FECHA_FIN']);
        $whereConditions[] = "FECHA_FIN = '" . $FECHA_FIN . "'" ;
    }
    if (isset($_GET['DOCUMENTO_IDENTIDAD'])) {
        $DOCUMENTO_IDENTIDAD = mysqli_real_escape_string($link, $_GET['DOCUMENTO_IDENTIDAD']);
        $whereConditions[] = "DOCUMENTO_IDENTIDAD = '" . $DOCUMENTO_IDENTIDAD . "'" ;
    }
    if (isset($_GET['CODIGO_BIBLIOTECA'])) {
        $CODIGO_BIBLIOTECA = mysqli_real_escape_string($link, $_GET['CODIGO_BIBLIOTECA']);
        $whereConditions[] = "CODIGO_BIBLIOTECA = '" . $CODIGO_BIBLIOTECA . "'" ;
    }
    if (isset($_GET['ISBN'])) {
        $ISBN = mysqli_real_escape_string($link, $_GET['ISBN']);
        $whereConditions[] = "ISBN = '" . $ISBN . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "DELETE FROM ALQUILA WHERE " . $whereClause;
    if(mysqli_query($link, $query)) {
        echo "<h3>Registro eliminado correctamente</h3>";
        echo "<a href='ALQUILA.php' class='btn'>VOLVER AL LISTADO</a>";
    } else {
        echo "<h3>Error al eliminar:</h3> " . mysqli_error($link);
    }
    mysqli_close($link);
} elseif (isset($_POST['btnActualizar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA DE DATOS PARA ACTUALIZACIÓN ---

	 // Procesando atributo: FECHA_INICIO
	 $FECHA_INICIO = "'" . $_POST['varFECHA_INICIO'] . "'";

	 // Procesando atributo: FECHA_FIN
	 $FECHA_FIN = "'" . $_POST['varFECHA_FIN'] . "'";

	 // Procesando atributo: DOCUMENTO_IDENTIDAD
	 $input_DOCUMENTO_IDENTIDAD = $_POST['varDOCUMENTO_IDENTIDAD'];
	 if (empty($input_DOCUMENTO_IDENTIDAD)) {
		 $DOCUMENTO_IDENTIDAD = "NULL";
	 } else {
		 $clean_DOCUMENTO_IDENTIDAD = mysqli_real_escape_string($link, $input_DOCUMENTO_IDENTIDAD);
		 $DOCUMENTO_IDENTIDAD = "'$clean_DOCUMENTO_IDENTIDAD'";
	 }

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
	 $setClauses = array();
	 if(isset($FECHA_INICIO)) {
		 $setClauses[] = "FECHA_INICIO = " . $FECHA_INICIO;
	 }
	 if(isset($FECHA_FIN)) {
		 $setClauses[] = "FECHA_FIN = " . $FECHA_FIN;
	 }
	 if(isset($DOCUMENTO_IDENTIDAD)) {
		 $setClauses[] = "DOCUMENTO_IDENTIDAD = " . $DOCUMENTO_IDENTIDAD;
	 }
	 if(isset($CODIGO_BIBLIOTECA)) {
		 $setClauses[] = "CODIGO_BIBLIOTECA = " . $CODIGO_BIBLIOTECA;
	 }
	 if(isset($ISBN)) {
		 $setClauses[] = "ISBN = " . $ISBN;
	 }
	 $whereConditions = array();
	 $FECHA_INICIO_original = mysqli_real_escape_string($link, $_POST['pk_FECHA_INICIO']);
	 $whereConditions[] = "FECHA_INICIO = '" . $FECHA_INICIO_original . "'" ;
	 $FECHA_FIN_original = mysqli_real_escape_string($link, $_POST['pk_FECHA_FIN']);
	 $whereConditions[] = "FECHA_FIN = '" . $FECHA_FIN_original . "'" ;
	 $DOCUMENTO_IDENTIDAD_original = mysqli_real_escape_string($link, $_POST['pk_DOCUMENTO_IDENTIDAD']);
	 $whereConditions[] = "DOCUMENTO_IDENTIDAD = '" . $DOCUMENTO_IDENTIDAD_original . "'" ;
	 $CODIGO_BIBLIOTECA_original = mysqli_real_escape_string($link, $_POST['pk_CODIGO_BIBLIOTECA']);
	 $whereConditions[] = "CODIGO_BIBLIOTECA = '" . $CODIGO_BIBLIOTECA_original . "'" ;
	 $ISBN_original = mysqli_real_escape_string($link, $_POST['pk_ISBN']);
	 $whereConditions[] = "ISBN = '" . $ISBN_original . "'" ;
	 $setClause = implode(', ', $setClauses);
	 $whereClause = implode(' AND ', $whereConditions);

	 // CONSULTA SQL DE ACTUALIZACIÓN
	 $query = "UPDATE ALQUILA SET " . $setClause . " WHERE " . $whereClause;
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Registro actualizado correctamente</h3>";
		 echo "<a href='ALQUILA.php' class='btn'>VOLVER AL LISTADO</a>";
	 } else {
		 echo "<h3>Error al actualizar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_POST['btnEnviar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA DATOS ---

	 // Procesando atributo: FECHA_INICIO
	 $FECHA_INICIO = "'" . $_POST['varFECHA_INICIO'] . "'";

	 // Procesando atributo: FECHA_FIN
	 $FECHA_FIN = "'" . $_POST['varFECHA_FIN'] . "'";

	 // Procesando atributo: DOCUMENTO_IDENTIDAD
	 $input_DOCUMENTO_IDENTIDAD = $_POST['varDOCUMENTO_IDENTIDAD'];
	 if (empty($input_DOCUMENTO_IDENTIDAD)) {
		 $DOCUMENTO_IDENTIDAD = "NULL";
	 } else {
		 $clean_DOCUMENTO_IDENTIDAD = mysqli_real_escape_string($link, $input_DOCUMENTO_IDENTIDAD);
		 $DOCUMENTO_IDENTIDAD = "'$clean_DOCUMENTO_IDENTIDAD'";
	 }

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

	 // CONSULTA SQL
	 $query = "INSERT INTO ALQUILA (FECHA_INICIO, FECHA_FIN, DOCUMENTO_IDENTIDAD, CODIGO_BIBLIOTECA, ISBN) VALUES ($FECHA_INICIO, $FECHA_FIN, $DOCUMENTO_IDENTIDAD, $CODIGO_BIBLIOTECA, $ISBN)";
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Datos insertados correctamente</h3>";
		 echo "<p>Registro creado: " . $DOCUMENTO_IDENTIDAD  . " - "  . $CODIGO_BIBLIOTECA  . " - "  . $ISBN . "</p>";
		 echo "<a href='' class='btn'>VOLVER AL FORMULARIO</a>";
	 } else {
		 echo "<h3>Error al insertar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_GET['view']) && $_GET['view'] == 'edit') {
    ?>
    <a href='ALQUILA.php' class='btn'>VOLVER AL LISTADO</a>
    <h1>EDITAR ALQUILA</h1>
    <?php
    $link = mysqli_connect("localhost", "root", "", "Biblioteca");
    if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
    $whereConditions = array();
    if (isset($_GET['FECHA_INICIO'])) {
        $FECHA_INICIO = mysqli_real_escape_string($link, $_GET['FECHA_INICIO']);
        $whereConditions[] = "FECHA_INICIO = '" . $FECHA_INICIO . "'" ;
    }
    if (isset($_GET['FECHA_FIN'])) {
        $FECHA_FIN = mysqli_real_escape_string($link, $_GET['FECHA_FIN']);
        $whereConditions[] = "FECHA_FIN = '" . $FECHA_FIN . "'" ;
    }
    if (isset($_GET['DOCUMENTO_IDENTIDAD'])) {
        $DOCUMENTO_IDENTIDAD = mysqli_real_escape_string($link, $_GET['DOCUMENTO_IDENTIDAD']);
        $whereConditions[] = "DOCUMENTO_IDENTIDAD = '" . $DOCUMENTO_IDENTIDAD . "'" ;
    }
    if (isset($_GET['CODIGO_BIBLIOTECA'])) {
        $CODIGO_BIBLIOTECA = mysqli_real_escape_string($link, $_GET['CODIGO_BIBLIOTECA']);
        $whereConditions[] = "CODIGO_BIBLIOTECA = '" . $CODIGO_BIBLIOTECA . "'" ;
    }
    if (isset($_GET['ISBN'])) {
        $ISBN = mysqli_real_escape_string($link, $_GET['ISBN']);
        $whereConditions[] = "ISBN = '" . $ISBN . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "SELECT * FROM ALQUILA WHERE " . $whereClause;
    $result = mysqli_query($link, $query);
    $row = mysqli_fetch_assoc($result);
    mysqli_close($link);
    ?>
<form method="POST" action="">
    <input type="hidden" name="pk_FECHA_INICIO" value="<?php echo $row['FECHA_INICIO']; ?>">
    <input type="hidden" name="pk_FECHA_FIN" value="<?php echo $row['FECHA_FIN']; ?>">
    <input type="hidden" name="pk_DOCUMENTO_IDENTIDAD" value="<?php echo $row['DOCUMENTO_IDENTIDAD']; ?>">
    <input type="hidden" name="pk_CODIGO_BIBLIOTECA" value="<?php echo $row['CODIGO_BIBLIOTECA']; ?>">
    <input type="hidden" name="pk_ISBN" value="<?php echo $row['ISBN']; ?>">
    <label>FECHA_INICIO:</label>
    <input type="date" name="varFECHA_INICIO" value="<?php echo $row['FECHA_INICIO']; ?>">
    <br>
    <label>FECHA_FIN:</label>
    <input type="date" name="varFECHA_FIN" value="<?php echo $row['FECHA_FIN']; ?>">
    <br>
<label style='color: #000080; font-family: Arial; font-size: 15px;'>SOCIA:</label>
<?php
$link_dd = mysqli_connect("localhost", "root", "", "Biblioteca");
$q_dd = "SELECT DOCUMENTO_IDENTIDAD FROM SOCIA ORDER BY DOCUMENTO_IDENTIDAD ASC";
$r_dd = mysqli_query($link_dd, $q_dd);
echo '<select name="varDOCUMENTO_IDENTIDAD" required>';
echo '<option value="" disabled selected>-- Seleccione --</option>';
while($row_dd = mysqli_fetch_assoc($r_dd)) {
	 $val = $row_dd['DOCUMENTO_IDENTIDAD'];
	 $selected = ($val == $row['DOCUMENTO_IDENTIDAD']) ? 'selected' : '';
	 echo "<option value='$val' $selected>$val</option>";
}
echo '</select>';
mysqli_close($link_dd);
?>
<br>
<label style='color: #000080; font-family: Arial; font-size: 15px;'>EJEMPLAR:</label>
<?php
$link_dd = mysqli_connect("localhost", "root", "", "Biblioteca");
$q_dd = "SELECT CODIGO_BIBLIOTECA FROM EJEMPLAR ORDER BY CODIGO_BIBLIOTECA ASC";
$r_dd = mysqli_query($link_dd, $q_dd);
echo '<select name="varCODIGO_BIBLIOTECA" required>';
echo '<option value="" disabled selected>-- Seleccione --</option>';
while($row_dd = mysqli_fetch_assoc($r_dd)) {
	 $val = $row_dd['CODIGO_BIBLIOTECA'];
	 $selected = ($val == $row['CODIGO_BIBLIOTECA']) ? 'selected' : '';
	 echo "<option value='$val' $selected>$val</option>";
}
echo '</select>';
mysqli_close($link_dd);
?>
<br>
<label style='color: #000080; font-family: Arial; font-size: 15px;'>LIBRO:</label>
<?php
$link_dd = mysqli_connect("localhost", "root", "", "Biblioteca");
$q_dd = "SELECT ISBN FROM LIBRO ORDER BY ISBN ASC";
$r_dd = mysqli_query($link_dd, $q_dd);
echo '<select name="varISBN" required>';
echo '<option value="" disabled selected>-- Seleccione --</option>';
while($row_dd = mysqli_fetch_assoc($r_dd)) {
	 $val = $row_dd['ISBN'];
	 $selected = ($val == $row['ISBN']) ? 'selected' : '';
	 echo "<option value='$val' $selected>$val</option>";
}
echo '</select>';
mysqli_close($link_dd);
?>
<br>
    <input type="submit" name="btnActualizar" value="ACTUALIZAR" class="btn">
</form>
<?php
} elseif (isset($_GET['view']) && $_GET['view'] == 'form') {
?>
<a href='ALQUILA.php' class='btn'>VOLVER AL LISTADO</a>
<h1>AÑADIR ALQUILA</h1>
<form method="POST" action="">
<label>FECHA_INICIO*:</label> <input name="varFECHA_INICIO" type="date"required><br>
<label>FECHA_FIN*:</label> <input name="varFECHA_FIN" type="date"required><br>
<label style='color: #000080; font-family: Arial; font-size: 15px;'>SOCIA:</label>
<?php
$link_dd = mysqli_connect("localhost", "root", "", "Biblioteca");
$q_dd = "SELECT DOCUMENTO_IDENTIDAD FROM SOCIA ORDER BY DOCUMENTO_IDENTIDAD ASC";
$r_dd = mysqli_query($link_dd, $q_dd);
echo '<select name="varDOCUMENTO_IDENTIDAD" required>';
echo '<option value="" disabled selected>-- Seleccione --</option>';
while($row_dd = mysqli_fetch_assoc($r_dd)) {
	 $val = $row_dd['DOCUMENTO_IDENTIDAD'];
	 echo "<option value='$val'>$val</option>";
}
echo '</select>';
mysqli_close($link_dd);
?>
<br>
<label style='color: #000080; font-family: Arial; font-size: 15px;'>EJEMPLAR:</label>
<?php
$link_dd = mysqli_connect("localhost", "root", "", "Biblioteca");
$q_dd = "SELECT CODIGO_BIBLIOTECA FROM EJEMPLAR ORDER BY CODIGO_BIBLIOTECA ASC";
$r_dd = mysqli_query($link_dd, $q_dd);
echo '<select name="varCODIGO_BIBLIOTECA" required>';
echo '<option value="" disabled selected>-- Seleccione --</option>';
while($row_dd = mysqli_fetch_assoc($r_dd)) {
	 $val = $row_dd['CODIGO_BIBLIOTECA'];
	 echo "<option value='$val'>$val</option>";
}
echo '</select>';
mysqli_close($link_dd);
?>
<br>
<label style='color: #000080; font-family: Arial; font-size: 15px;'>LIBRO:</label>
<?php
$link_dd = mysqli_connect("localhost", "root", "", "Biblioteca");
$q_dd = "SELECT ISBN FROM LIBRO ORDER BY ISBN ASC";
$r_dd = mysqli_query($link_dd, $q_dd);
echo '<select name="varISBN" required>';
echo '<option value="" disabled selected>-- Seleccione --</option>';
while($row_dd = mysqli_fetch_assoc($r_dd)) {
	 $val = $row_dd['ISBN'];
	 echo "<option value='$val'>$val</option>";
}
echo '</select>';
mysqli_close($link_dd);
?>
<br>
<input type="submit" name="btnEnviar" value="DAR DE ALTA" class="btn">
</form>
<?php
} else {
?>
<h1>LISTADO DE ALQUILA</h1>
<a href='HOME.php' class='btn'>HOME</a>
<a href='ALQUILA.php?view=form' class='btn'>AÑADIR NUEVO</a>
<?php
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
	 $query = "SELECT * FROM ALQUILA";
	 $result = mysqli_query($link, $query);
	 if (mysqli_num_rows($result) > 0) {
		 echo "<table style='width:calc(100% - 40px); margin:0 20px; border-collapse: collapse;'>";
		 echo "<tr>";
		 echo "<th style='text-align:center;'>FECHA_INICIO</th>";
		 echo "<th style='text-align:center;'>FECHA_FIN</th>";
		 echo "<th class='pk' style='text-align:center;'>DOCUMENTO_IDENTIDAD</th>";
		 echo "<th class='pk' style='text-align:center;'>CODIGO_BIBLIOTECA</th>";
		 echo "<th class='pk' style='text-align:center;'>ISBN</th>";
		 echo "<th class='pk'>ACCIONES</th>";
		 echo "</tr>";
		 while($row = mysqli_fetch_assoc($result)) {
			 echo "<tr>";
			 echo "<td style='text-align:center;'>" . $row['FECHA_INICIO'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['FECHA_FIN'] . "</td>";
			 echo "<td class='pk' style='text-align:center;'>" . $row['DOCUMENTO_IDENTIDAD'] . "</td>";
			 echo "<td class='pk' style='text-align:center;'>" . $row['CODIGO_BIBLIOTECA'] . "</td>";
			 echo "<td class='pk' style='text-align:center;'>" . $row['ISBN'] . "</td>";
			 echo "<td class='actions'>";
			 // Construir parámetros para claves primarias
			 $keyParams = array();
			 $keyParams[] = "FECHA_INICIO=" . urlencode($row['FECHA_INICIO']);
			 $keyParams[] = "FECHA_FIN=" . urlencode($row['FECHA_FIN']);
			 $keyParams[] = "DOCUMENTO_IDENTIDAD=" . urlencode($row['DOCUMENTO_IDENTIDAD']);
			 $keyParams[] = "CODIGO_BIBLIOTECA=" . urlencode($row['CODIGO_BIBLIOTECA']);
			 $keyParams[] = "ISBN=" . urlencode($row['ISBN']);
			 $keyString = implode('&', $keyParams);
			 echo "<a href='?view=edit&" . $keyString . "' class='btn btn-edit'>EDITAR</a>";
			 echo "<a href='?delete=1&" . $keyString . "' onclick='return confirm(\"¿Está seguro de eliminar este registro?\");' class='btn btn-delete'>ELIMINAR</a>";
			 echo "</td>";
			 echo "</tr>";
		 }
		 echo "</table>";
	 } else {
		 echo "<p style='text-align:center'>Sin Datos.</p>";
	 }
	 mysqli_close($link);
?>
<?php
}
?>
</body>
</html>
