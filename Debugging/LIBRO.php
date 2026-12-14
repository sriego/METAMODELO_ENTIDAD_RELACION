<!DOCTYPE html>
<html>
<head>
	<title>
		LIBRO
	</title>
</head>
<body>
	<style>
		body { background-color: #F0F8FF; font-family: sans-serif; padding: 20px; }
		h1 { color: #000080;
			 font-family: Arial;
			 font-size: 30px;
			 text-align: Center;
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
			color: #000080;
			text-decoration: none;
			border: 2px solid #000080;
			border-radius: 8px;
			font-weight: bold;
			transition: all 0.3s;
		}
		.btn:hover {
			background-color: #000080;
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
    if (isset($_GET['ISBN'])) {
        $ISBN = mysqli_real_escape_string($link, $_GET['ISBN']);
        $whereConditions[] = "ISBN = '" . $ISBN . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "DELETE FROM LIBRO WHERE " . $whereClause;
    if(mysqli_query($link, $query)) {
        echo "<h3>Registro eliminado correctamente</h3>";
        echo "<a href='LIBRO.php' class='btn'>VOLVER AL LISTADO</a>";
    } else {
        echo "<h3>Error al eliminar:</h3> " . mysqli_error($link);
    }
    mysqli_close($link);
} elseif (isset($_POST['btnActualizar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA DE DATOS PARA ACTUALIZACIÓN ---

	 // Procesando atributo: TITULO
	 $input_TITULO = $_POST['varTITULO'];
	 if (empty($input_TITULO)) {
		 $TITULO = "NULL";
	 } else {
		 $clean_TITULO = mysqli_real_escape_string($link, $input_TITULO);
		 $TITULO = "'$clean_TITULO'";
	 }

	 // Procesando atributo: GENERO
	 $input_GENERO = $_POST['varGENERO'];
	 if (empty($input_GENERO)) {
		 $GENERO = "NULL";
	 } else {
		 $clean_GENERO = mysqli_real_escape_string($link, $input_GENERO);
		 $GENERO = "'$clean_GENERO'";
	 }

	 // Procesando atributo: FECHA_PUBLICACION
	 $FECHA_PUBLICACION = "'" . $_POST['varFECHA_PUBLICACION'] . "'";

	 // Procesando atributo: PAGINAS
	 $input_PAGINAS = $_POST['varPAGINAS'];
	 if (empty($input_PAGINAS)) {
		 $PAGINAS = 50;
	 } else {
		 $PAGINAS = "'" . $input_PAGINAS . "'";
	 }

	 // Procesando atributo: ISBN_PRECUELA
	 $input_ISBN_PRECUELA = $_POST['varISBN_PRECUELA'];
	 if (empty($input_ISBN_PRECUELA)) {
		 $ISBN_PRECUELA = "NULL";
	 } else {
		 $clean_ISBN_PRECUELA = mysqli_real_escape_string($link, $input_ISBN_PRECUELA);
		 $ISBN_PRECUELA = "'$clean_ISBN_PRECUELA'";
	 }

	 // Procesando atributo: TIPO
	 $input_TIPO = $_POST['varTIPO'];
	 if (empty($input_TIPO)) {
		 $TIPO = "NULL";
	 } else {
		 $clean_TIPO = mysqli_real_escape_string($link, $input_TIPO);
		 $TIPO = "'$clean_TIPO'";
	 }
	 $setClauses = array();
	 if(isset($TITULO)) {
		 $setClauses[] = "TITULO = " . $TITULO;
	 }
	 if(isset($GENERO)) {
		 $setClauses[] = "GENERO = " . $GENERO;
	 }
	 if(isset($FECHA_PUBLICACION)) {
		 $setClauses[] = "FECHA_PUBLICACION = " . $FECHA_PUBLICACION;
	 }
	 if(isset($PAGINAS)) {
		 $setClauses[] = "PAGINAS = " . $PAGINAS;
	 }
	 if(isset($ISBN_PRECUELA)) {
		 $setClauses[] = "ISBN_PRECUELA = " . $ISBN_PRECUELA;
	 }
	 if(isset($TIPO)) {
		 $setClauses[] = "TIPO = " . $TIPO;
	 }
	 $whereConditions = array();
	 $ISBN = mysqli_real_escape_string($link, $_POST['pk_ISBN']);
	 $whereConditions[] = "ISBN = '" . $ISBN . "'" ;
	 $setClause = implode(', ', $setClauses);
	 $whereClause = implode(' AND ', $whereConditions);

	 // CONSULTA SQL DE ACTUALIZACIÓN
	 $query = "UPDATE LIBRO SET " . $setClause . " WHERE " . $whereClause;
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Registro actualizado correctamente</h3>";
		 echo "<a href='LIBRO.php' class='btn'>VOLVER AL LISTADO</a>";
	 } else {
		 echo "<h3>Error al actualizar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_POST['btnEnviar'])){
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }

	 // --- RECOGIDA Y LIMPIEZA DE DATOS ---

	 // Procesando atributo: ISBN
	 $input_ISBN = $_POST['varISBN'];
	 if (empty($input_ISBN)) {
		 $ISBN = "NULL";
	 } else {
		 $clean_ISBN = mysqli_real_escape_string($link, $input_ISBN);
		 $ISBN = "'$clean_ISBN'";
	 }

	 // Procesando atributo: TITULO
	 $input_TITULO = $_POST['varTITULO'];
	 if (empty($input_TITULO)) {
		 $TITULO = "NULL";
	 } else {
		 $clean_TITULO = mysqli_real_escape_string($link, $input_TITULO);
		 $TITULO = "'$clean_TITULO'";
	 }

	 // Procesando atributo: GENERO
	 $input_GENERO = $_POST['varGENERO'];
	 if (empty($input_GENERO)) {
		 $GENERO = "NULL";
	 } else {
		 $clean_GENERO = mysqli_real_escape_string($link, $input_GENERO);
		 $GENERO = "'$clean_GENERO'";
	 }

	 // Procesando atributo: FECHA_PUBLICACION
	 $FECHA_PUBLICACION = "'" . $_POST['varFECHA_PUBLICACION'] . "'";

	 // Procesando atributo: PAGINAS
	 $input_PAGINAS = $_POST['varPAGINAS'];
	 if (empty($input_PAGINAS)) {
		 $PAGINAS = 50;
	 } else {
		 $PAGINAS = "'" . $input_PAGINAS . "'";
	 }

	 // Procesando atributo: ISBN_PRECUELA
	 $input_ISBN_PRECUELA = $_POST['varISBN_PRECUELA'];
	 if (empty($input_ISBN_PRECUELA)) {
		 $ISBN_PRECUELA = "NULL";
	 } else {
		 $clean_ISBN_PRECUELA = mysqli_real_escape_string($link, $input_ISBN_PRECUELA);
		 $ISBN_PRECUELA = "'$clean_ISBN_PRECUELA'";
	 }

	 // Procesando atributo: TIPO
	 $input_TIPO = $_POST['varTIPO'];
	 if (empty($input_TIPO)) {
		 $TIPO = "NULL";
	 } else {
		 $clean_TIPO = mysqli_real_escape_string($link, $input_TIPO);
		 $TIPO = "'$clean_TIPO'";
	 }

	 // CONSULTA SQL
	 $query = "INSERT INTO LIBRO (ISBN, TITULO, GENERO, FECHA_PUBLICACION, PAGINAS, ISBN_PRECUELA, TIPO) VALUES ($ISBN, $TITULO, $GENERO, $FECHA_PUBLICACION, $PAGINAS, $ISBN_PRECUELA, $TIPO)";
	 if(mysqli_query($link, $query)) {
		 echo "<h3>Datos insertados correctamente</h3>";
		 echo "<p>Registro creado: " . $ISBN . "</p>";
		 echo "<a href='' class='btn'>VOLVER AL FORMULARIO</a>";
	 } else {
		 echo "<h3>Error al insertar:</h3> " . mysqli_error($link);
	 }
	 mysqli_close($link);
} elseif (isset($_GET['view']) && $_GET['view'] == 'edit') {
    ?>
    <a href='LIBRO.php' class='btn'>VOLVER AL LISTADO</a>
    <h1>EDITAR LIBRO</h1>
    <?php
    $link = mysqli_connect("localhost", "root", "", "Biblioteca");
    if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
    $whereConditions = array();
    if (isset($_GET['ISBN'])) {
        $ISBN = mysqli_real_escape_string($link, $_GET['ISBN']);
        $whereConditions[] = "ISBN = '" . $ISBN . "'" ;
    }
    $whereClause = implode(' AND ', $whereConditions);
    $query = "SELECT * FROM LIBRO WHERE " . $whereClause;
    $result = mysqli_query($link, $query);
    $row = mysqli_fetch_assoc($result);
    mysqli_close($link);
    ?>
<form method="POST" action="">
    <input type="hidden" name="pk_ISBN" value="<?php echo $row['ISBN']; ?>">
    <label>ISBN:</label>
    <input type="text" value="<?php echo $row['ISBN']; ?>" readonly>
    <br>
    <label>TITULO:</label>
    <input type="text" name="varTITULO" value="<?php echo $row['TITULO']; ?>" >
    <br>
    <label>GENERO:</label>
    <?php
    $currentValue = $row['GENERO'];
    $enumValues = array('Narrativa', 'Poesia', 'Teatro', 'Ciencia Ficcion', 'Fantasia', 'Terror', 'Novela Negra', 'Romantica', 'Historica', 'Biografia', 'Ensayo', 'Autoayuda', 'Infantil', 'Juvenil', 'Comic', 'Manga', 'Viajes', 'Cocina', 'Hombres Lobo');
    echo '<select name="varGENERO">';
    foreach($enumValues as $value) {
        $selected = ($value == $currentValue) ? 'selected' : '';
        echo "<option value='$value' $selected>$value</option>";
    }
    echo '</select>';
    ?>
    <br>
    <label>FECHA_PUBLICACION:</label>
    <input type="date" name="varFECHA_PUBLICACION" value="<?php echo $row['FECHA_PUBLICACION']; ?>" >
    <br>
    <label>PAGINAS:</label>
    <input type="number" name="varPAGINAS" value="<?php echo $row['PAGINAS']; ?>"  min="50" max="10000">
    <br>
<label style='color: #000080; font-family: Arial; font-size: 15px;'>ISBN_PRECUELA:</label>
<?php
$link_dd = mysqli_connect("localhost", "root", "", "Biblioteca");
$q_dd = "SELECT ISBN FROM LIBRO ORDER BY ISBN ASC";
$r_dd = mysqli_query($link_dd, $q_dd);
echo '<select name="varISBN_PRECUELA" >';
echo '<option value="">-- Ninguno --</option>';
while($row_dd = mysqli_fetch_assoc($r_dd)) {
	 $val = $row_dd['ISBN'];
	 $selected = ($val == $row['ISBN_PRECUELA']) ? 'selected' : '';
	 echo "<option value='$val' $selected>$val</option>";
}
echo '</select>';
mysqli_close($link_dd);
?>
<br>
    <label>TIPO:</label>
    <input type="text" name="varTIPO" value="<?php echo $row['TIPO']; ?>"> <br>
    <input type="submit" name="btnActualizar" value="ACTUALIZAR" class="btn">
</form>
<?php
} elseif (isset($_GET['view']) && $_GET['view'] == 'form') {
?>
<a href='LIBRO.php' class='btn'>VOLVER AL LISTADO</a>
<h1>AÑADIR LIBRO</h1>
<form method="POST" action="">

<label>ISBN*:</label> <input name="varISBN" type="text"required><br>
<label>TITULO*:</label> <input name="varTITULO" type="text"required><br>
<label style="color: #6abce2; font-family: Arial; font-size: 15px; ">GENERO:</label><select name="varGENERO" required>
	<option value="Narrativa">Narrativa</option>
	<option value="Poesia">Poesia</option>
	<option value="Teatro">Teatro</option>
	<option value="Ciencia Ficcion">Ciencia Ficcion</option>
	<option value="Fantasia">Fantasia</option>
	<option value="Terror">Terror</option>
	<option value="Novela Negra">Novela Negra</option>
	<option value="Romantica">Romantica</option>
	<option value="Historica">Historica</option>
	<option value="Biografia">Biografia</option>
	<option value="Ensayo">Ensayo</option>
	<option value="Autoayuda">Autoayuda</option>
	<option value="Infantil">Infantil</option>
	<option value="Juvenil">Juvenil</option>
	<option value="Comic">Comic</option>
	<option value="Manga">Manga</option>
	<option value="Viajes">Viajes</option>
	<option value="Cocina">Cocina</option>
	<option value="Hombres Lobo">Hombres Lobo</option>
</select><br>
<label>FECHA_PUBLICACION:</label> <input name="varFECHA_PUBLICACION" type="date"><br>
<label>PAGINAS:</label> <input name="varPAGINAS" type="number" min="50" max="10000"><br>
<label style='color: #000080; font-family: Arial; font-size: 15px;'>ISBN_PRECUELA:</label>
<?php
$link_dd = mysqli_connect("localhost", "root", "", "Biblioteca");
$q_dd = "SELECT ISBN FROM LIBRO ORDER BY ISBN ASC";
$r_dd = mysqli_query($link_dd, $q_dd);
echo '<select name="varISBN_PRECUELA" >';
echo '<option value="">-- Ninguno --</option>';
while($row_dd = mysqli_fetch_assoc($r_dd)) {
	 $val = $row_dd['ISBN'];
	 echo "<option value='$val'>$val</option>";
}
echo '</select>';
mysqli_close($link_dd);
?>
<br>
<label>TIPO:</label><select name="varTIPO" required>
	<option value="Secuela directa">Secuela directa</option>
	<option value="secuela tardía">secuela tardía</option>
	<option value="intercuela">intercuela</option>
	<option value="spin-off">spin-off</option>
	<option value="historia paralela">historia paralela</option>
	<option value="historia alternativa">historia alternativa</option>
	<option value="reinterpretación">reinterpretación</option>
	<option value="trilogía/saga">trilogía/saga</option>
	<option value="continuación independiente">continuación independiente</option>
	<option value="secuela cronológica">secuela cronológica</option>
	<option value="secuela no cronológica">secuela no cronológica</option>
	<option value="mismo universo">mismo universo</option>
	<option value="crossover">crossover</option>
	<option value="antología relacionada">antología relacionada</option>
	<option value="reescritura">reescritura</option>
	<option value="secuela canónica">secuela canónica</option>
	<option value="secuela no canónica">secuela no canónica</option>
</select><br>
<input type="submit" name="btnEnviar" value="DAR DE ALTA" class="btn">
</form>

<?php
} else {
?>
<h1>LIBRO</h1>
<a href='HOME.php' class='btn'>HOME</a>
<a href='LIBRO.php?view=form' class='btn'>AÑADIR NUEVO</a>
<?php
	 $link = mysqli_connect("localhost", "root", "", "Biblioteca");
	 if($link === false) { die("ERROR: No se pudo conectar" . mysqli_connect_error()); }
	 $query = "SELECT * FROM LIBRO";
	 $result = mysqli_query($link, $query);
	 if (mysqli_num_rows($result) > 0) {
		 echo "<table style='width:calc(100% - 40px); margin: 0 20px; border-collapse: collapse;'>";
		 echo "<tr>";
		 echo "<th class='pk'>ISBN</th>";
		 echo "<th style='text-align:center;'>TITULO</th>";
		 echo "<th style='text-align:center;color:#6abce2;font-family:Arial;font-size:15px;'>GENERO</th>";
		 echo "<th style='text-align:center;'>FECHA_PUBLICACION</th>";
		 echo "<th style='text-align:center;'>PAGINAS</th>";
		 echo "<th style='text-align:center;'>ISBN_PRECUELA</th>";
		 echo "<th style='text-align:center;'>TIPO</th>";
		 echo "<th class='pk'>ACCIONES</th>";
		 echo "</tr>";
		 while($row = mysqli_fetch_assoc($result)) {
			 echo "<tr>";
			 echo "<td class='pk'>" . $row['ISBN'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['TITULO'] . "</td>";
			 echo "<td style='text-align:center;color:#6abce2;font-family:Arial;font-size:15px;'>" . $row['GENERO'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['FECHA_PUBLICACION'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['PAGINAS'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['ISBN_PRECUELA'] . "</td>";
			 echo "<td style='text-align:center;'>" . $row['TIPO'] . "</td>";
			 $keyParams = "ISBN=" . urlencode($row['ISBN']);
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
