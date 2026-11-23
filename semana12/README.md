# semana 12 - Archivos, providers y datos estructurados

Reescritura en PowerShell 7 del organizador de archivos con Group-Object y Measure-Object.

## Ejecucion
pwsh ./organizar-archivos.ps1 [-WhatIf]

## Prueba con -WhatIf
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized".
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized".
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized".
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized".
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized".
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized".
What if: Performing the operation "Create Directory" on target "Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/dato1.csv Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/dato10.csv Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/dato2.csv Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/dato3.csv Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/dato4.csv Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/dato5.csv Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/dato6.csv Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/dato7.csv Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/dato8.csv Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/dato9.csv Destination: /home/wgareca/terminal-lab/semana12/organized/otros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/app1.log Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/app10.log Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/app2.log Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/app3.log Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/app4.log Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/app5.log Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/app6.log Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/app7.log Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/app8.log Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/app9.log Destination: /home/wgareca/terminal-lab/semana12/organized/registros".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/img1.png Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/img10.png Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/img2.png Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/img3.png Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/img4.png Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/img5.png Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/img6.png Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/img7.png Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/img8.png Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/img9.png Destination: /home/wgareca/terminal-lab/semana12/organized/imagenes".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/script1.sh Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/script10.sh Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/script2.sh Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/script3.sh Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/script4.sh Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/script5.sh Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/script6.sh Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/script7.sh Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/script8.sh Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/script9.sh Destination: /home/wgareca/terminal-lab/semana12/organized/scripts".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/doc1.txt Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/doc10.txt Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/doc2.txt Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/doc3.txt Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/doc4.txt Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/doc5.txt Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/doc6.txt Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/doc7.txt Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/doc8.txt Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Move File" on target "Item: /tmp/trabajo_s12/doc9.txt Destination: /home/wgareca/terminal-lab/semana12/organized/documentos".
What if: Performing the operation "Aplicar permisos" on target "organized".
