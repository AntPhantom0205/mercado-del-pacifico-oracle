 --admin/borrar_usuarios.sql
-- deshace crear_usuarios.sql. ejecutar como system dentro de xepdb1.
-- cuidado: borra los usuarios, sus tablas y los archivos .dbf.
-- usar solo para empezar de cero.

--Borrar el usuario
drop user mercado_pacifico cascade;
--Borrar el TableSpace
drop tablespace ts_mercado including contents and datafiles;