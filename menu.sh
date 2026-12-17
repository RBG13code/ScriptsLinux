#!/bin/bash
opcion=0
while [ $opcion != 5 ]; do
	echo "================================"
	echo "1. Crear usuario"
	echo "2. Crear grupo"
	echo "3. Eliminar usuario"
	echo "4. Eliminar grupo"
	echo "5. Salir"
	echo "================================"
	echo "Que deseas hacer?"
	echo "================================"
	read opcion
	case "$opcion" in
		1) echo "Que usuario deseas crear?"
		   read nombreusu
		   echo "Seguro que deseas crear $nombreusu? Y/N"
		   read opcion
		   if [ $opcion = "Y" ] || [ $opcion = "y" ]; then
		   	if [ -z $(cut -d ":" -f1 /etc/passwd | grep -x $nombreusu) ]; then
			   sudo adduser $nombreusu
			   echo "Usuario $nombreusu creado."
		   	else
				echo "No se pudo completar la operación, el usuario $nombreusu ya existe."
			fi
		   else
			   echo "De acuerdo"
			   exit
		   fi
		   ;;
	   	2) echo "Que grupo deseas crear?"
		   read nombregru
		   echo "Seguro que deseas crear $nombregru? Y/N"
		   read opcion
		   if [ $opcion = "Y" ] || [ $opcion = "y" ]; then
			if [ -z $(cut -d ":" -f1 /etc/group | grep -x $nombregru) ]; then
			   sudo addgroup $nombregru
			   echo "Grupo $nombregru creado."
			else
				echo "No se pudo completar la opreación, el grupo $nombregru ya existe."
			fi
		   else
			   echo "De acuerdo."
			   exit
		   fi;;
		3) echo "Que usuario deseas eliminar?"
		   read usuariodel
		   echo "Seguro que deseas eliminar el usuario $usuariodel? Y/N"
		   read opcion
		   if [ $opcion = "Y" ] || [ $opcion = "y" ]; then
			if [ -n "$(cut -d ":" -f1 /etc/passwd | grep -x $usuariodel)" ]; then
			   sudo deluser $usuariodel
			   echo "Usuario $usuariodel eliminado."
			else
				echo "No se pudo completar la operación, el usuario $usuariodel no existe."
			fi
		   else
			   echo "De acuerdo"
			   exit
		   fi
		   ;;
		4) echo "Que grupo deseas eliminar?"
		   read grupodel
		   echo "Seguro que deseas eliminar el grupo $grupodel? Y/N"
		   read opcion
		   if [ $opcion = "Y" ] || [ $opcion = "y" ]; then
			if [ -n "$(cut -d ":" -f1 /etc/group | grep -x $grupodel)" ]; then
			   sudo delgroup $grupodel
			   echo "Grupo $grupodel eliminado."
			else
				echo "No se pudo completar la operación, el grupo $grupodel no existe."
			fi
		   else
			   echo "De acuerdo"
			   exit
		   fi
		   ;;
		5) ;;
	esac		  
done
