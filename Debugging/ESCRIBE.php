<!DOCTYPE html>
<html>
<head>
	<title>
		ESCRIBE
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
    if (isset($_GET['ID_AUTOR'])) {
        $ID_AUTOR = mysqli_real_escape_string($link, $_GET['ID_AUTOR']);
        $whereConditions[] = "ID_AUTOR = '" . $ID_AUTOR . "'" ;
    }
    if (isset($_GET['ISBN'])) {
        $ISBN = mysqli_real_escape_string($link, $_GET['ISBN']);
        $whereConditions[] = "ISBN = '" . $ISBN . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "DELETE FROM ESCRIBE WHERE " . $whereClause;
    if(mysqli_query($link, $query)) {
        echo "<h3>Registro eliminado correctamente</h3>";
        echo "<a href='ESCRIBE.php' class='btn'>VOLVER AL LISTADO</a>";
    } else {
        echo "<h3>Error al eliminar:</h3> " . mysqli_error($link);
    }
    mysqli_close($link);
} elseif (isset($_POST['btnActualizar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA DE DATOS PARA ACTUALIZACIÓN ---

	 // Procesando atributo: ID_AUTOR
	 $input_ID_AUTOR = $_POST['varID_AUTOR'];
	 if (empty($input_ID_AUTOR)) {
		 $ID_AUTOR = "NULL";
	 } else {
		 $clean_ID_AUTOR = mysqli_real_escape_string($link, $input_ID_AUTOR);
		 $ID_AUTOR = "'$clean_ID_AUTOR'";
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
	 if(isset($ID_AUTOR)) {
		 $setClauses[] = "ID_AUTOR = " . $ID_AUTOR;
	 }
	 if(isset($ISBN)) {
		 $setClauses[] = "ISBN = " . $ISBN;
	 }
	 $whereConditions = array();
	 $ID_AUTOR_original = mysqli_real_escape_string($link, $_POST['pk_ID_AUTOR']);
	 $whereConditions[] = "ID_AUTOR = '" . $ID_AUTOR_original . "'" ;
	 $ISBN_original = mysqli_real_escape_string($link, $_POST['pk_ISBN']);
	 $whereConditions[] = "ISBN = '" . $ISBN_original . "'" ;
	 $setClause = implode(', ', $setClauses);
	 $whereClause = implode(' AND ', $whereConditions);

	 // CONSULTA SQL DE ACTUALIZACIÓN
	 $query = "UPDATE ESCRIBE SET " . $setClause . " WHERE " . $whereClause;
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Registro actualizado correctamente</h3>";
		 echo "<a href='ESCRIBE.php' class='btn'>VOLVER AL LISTADO</a>";
	 } else {
		 echo "<h3>Error al actualizar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_POST['btnEnviar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA DATOS ---

	 // Procesando atributo: ID_AUTOR
	 $input_ID_AUTOR = $_POST['varID_AUTOR'];
	 if (empty($input_ID_AUTOR)) {
		 $ID_AUTOR = "NULL";
	 } else {
		 $clean_ID_AUTOR = mysqli_real_escape_string($link, $input_ID_AUTOR);
		 $ID_AUTOR = "'$clean_ID_AUTOR'";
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
	 $query = "INSERT INTO ESCRIBE (ID_AUTOR, ISBN) VALUES ($ID_AUTOR, $ISBN)";
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Datos insertados correctamente</h3>";
		 echo "<p>Registro creado: " . $ID_AUTOR  . " - "  . $ISBN . "</p>";
		 echo "<a href='' class='btn'>VOLVER AL FORMULARIO</a>";
	 } else {
		 echo "<h3>Error al insertar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_GET['view']) && $_GET['view'] == 'edit') {
    ?>
    <a href='ESCRIBE.php' class='btn'>VOLVER AL LISTADO</a>
    <h1>EDITAR ESCRIBE</h1>
    <?php
    $link = mysqli_connect("localhost", "root", "", "Biblioteca");
    if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
    $whereConditions = array();
    if (isset($_GET['ID_AUTOR'])) {
        $ID_AUTOR = mysqli_real_escape_string($link, $_GET['ID_AUTOR']);
        $whereConditions[] = "ID_AUTOR = '" . $ID_AUTOR . "'" ;
    }
    if (isset($_GET['ISBN'])) {
        $ISBN = mysqli_real_escape_string($link, $_GET['ISBN']);
        $whereConditions[] = "ISBN = '" . $ISBN . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "SELECT * FROM ESCRIBE WHERE " . $whereClause;
    $result = mysqli_query($link, $query);
    $row = mysqli_fetch_assoc($result);
    mysqli_close($link);
    ?>
<form method="POST" action="">
    <input type="hidden" name="pk_ID_AUTOR" value="<?php echo $row['ID_AUTOR']; ?>">
    <input type="hidden" name="pk_ISBN" value="<?php echo $row['ISBN']; ?>">
<label style='color: #000080; font-family: Arial; font-size: 15px;'>AUTOR:</label>
<?php
$link_dd = mysqli_connect("localhost", "root", "", "Biblioteca");
$q_dd = "SELECT ID_AUTOR FROM AUTOR ORDER BY ID_AUTOR ASC";
$r_dd = mysqli_query($link_dd, $q_dd);
echo '<select name="varID_AUTOR" required>';
echo '<option value="" disabled selected>-- Seleccione --</option>';
while($row_dd = mysqli_fetch_assoc($r_dd)) {
	 $val = $row_dd['ID_AUTOR'];
	 $selected = ($val == $row['ID_AUTOR']) ? 'selected' : '';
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
<a href='ESCRIBE.php' class='btn'>VOLVER AL LISTADO</a>
<h1>AÑADIR ESCRIBE</h1>
<form method="POST" action="">
<label style='color: #000080; font-family: Arial; font-size: 15px;'>AUTOR:</label>
<?php
$link_dd = mysqli_connect("localhost", "root", "", "Biblioteca");
$q_dd = "SELECT ID_AUTOR FROM AUTOR ORDER BY ID_AUTOR ASC";
$r_dd = mysqli_query($link_dd, $q_dd);
echo '<select name="varID_AUTOR" required>';
echo '<option value="" disabled selected>-- Seleccione --</option>';
while($row_dd = mysqli_fetch_assoc($r_dd)) {
	 $val = $row_dd['ID_AUTOR'];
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
<h1>LISTADO DE ESCRIBE</h1>
<a href='HOME.php' class='btn'>HOME</a>
<a href='ESCRIBE.php?view=form' class='btn'>AÑADIR NUEVO</a>
<?php
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
	 $query = "SELECT * FROM ESCRIBE";
	 $result = mysqli_query($link, $query);
	 if (mysqli_num_rows($result) > 0) {
		 echo "<table style='width:calc(100% - 40px); margin:0 20px; border-collapse: collapse;'>";
		 echo "<tr>";
		 echo "<th class='pk' style='text-align:center;'>ID_AUTOR</th>";
		 echo "<th class='pk' style='text-align:center;'>ISBN</th>";
		 echo "<th class='pk'>ACCIONES</th>";
		 echo "</tr>";
		 while($row = mysqli_fetch_assoc($result)) {
			 echo "<tr>";
			 echo "<td class='pk' style='text-align:center;'>" . $row['ID_AUTOR'] . "</td>";
			 echo "<td class='pk' style='text-align:center;'>" . $row['ISBN'] . "</td>";
			 echo "<td class='actions'>";
			 // Construir parámetros para claves primarias
			 $keyParams = array();
			 $keyParams[] = "ID_AUTOR=" . urlencode($row['ID_AUTOR']);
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
