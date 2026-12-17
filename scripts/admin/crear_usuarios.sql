--admin/crear_usuario.sql
--Crear el tablespace y un usuario para el proyecto y otro para la practica 
--para que las tablas sean Secretas se hará uso de / para que oracle te pida 
--los datos.
select file_name from dba_data_files;
show con_name;

--1. Proyecto: Espacio propio
create tablespace ts_mercado
datafile '&&ruta_datos\ts_mercado1.dbf'
size 100m
autoextend on next 50m maxsize 1g;

create user mercado_pacifico identified by "&clave_proyecto"
default tablespace ts_mercado
temporary tablespace temp
quota unlimited on ts_mercado;

--Permisos
grant create session,
      create table,
      create sequence,
      create view,
      create procedure,
      create trigger
to mercado_pacifico;

