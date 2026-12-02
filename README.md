# Obligatorio-ISC
Obligatorio Implementación de soluciones cloud Lopez-Casavalle

# Infraestructura automatizada con terraform

## Descripción del proyecto:

La idea del proyecto es poder desplegar de forma automática, en AWS, una infraestructura capaz de sostener una aplicación web de venta de productos.

La aplicación será desplegada a través de contenedores Docker dentro de las instancias EC2 en AWS. La imagen de los contenedores está basada en la imagen inicial "php:8.2-apache" y haremos un build con la aplicación y configuraciones pertinentes. Esta nueva imagen estará subida a un repositorio público en DockerHUB y es a donde le diremos a nuestras instancias que vayan a buscarla.

Esta debe ser tolerante a fallas, debe poder soportar picos de tráfico, debe estar restringida al máximo (es decir, de toda la infraestructura, solo vamos a poder acceder a las instancias (aplicación) y únicamente mediante nuestro Load Balancer) y deberá tener una solución de respaldos.

Para lograr nuestro objetivo, los servicios de AWS a implementar serán los siguientes:
- VPC
- Subnets públicas y privadas asociadas a Availability Zones diferentes
- Internet Gateway
- Load Balancer
- Launch Template (Instancias EC2 (t3.micro))
- Target Group
- Auto Scaling Group
- RDS (Configurado con Multi-AZ)
- RDS Snapshots
- Security Groups
- CloudWatch

NOTA:
Se comprobó el funcionamiento del repositorio en las distribuciones de Linux NixOS y CentOS Stream 9. La documentación está basada en CentOS Stream 9 (arquitectura x86_64).

## Diagrama de arquitectura

![](./Imagen/drawio.png)

## Datos de la infraestructura

### Instancias
| Componente          |Especificación           |
| :------------------ | :---------------------- | 
| Tipo de instancia   | t3.micro                |
| AMI                 | Amazon Linux            |
| DB                  | MySQL 5.7 (RDS)         |
| Runtime web         | PHP 8.2 (Apache)        |
| Alta disponibilidad | RDS Multi-AZ (Failover) |

### Networking
| Componente            | CIDR Block    |
|:--------------------- | :------------ |
| **VPC**               | `10.0.0.0/16` |
| **Subred publica 1**  | `10.0.1.0/24` |
| **Subred publica 2**  | `10.0.2.0/24` |
| **Subred privada 1**  | `10.0.5.0/24` |
| **Subred privada 2**  | `10.0.6.0/24` |

### Security Groups
| Componente     | Reglas (Ingress)           |
| :------------- | :------------------------- |
| **SG del ALB** | *TCP/80* desde `0.0.0.0/0` |
| **SG del ASG** | *TCP/80* desde el ALB      |
| **SG del RDS** | *TCP/3306* desde el ASG    |

### Lista de repositorios 

Para tener una infraestructura modular permitiendo que sea reutilizable, de fácil mantenimiento y tener versiones independientes, implementamos una estructura multi-repo bajo la organización **ISC-Obligatorio**. Cada servicio esta aislado en su propio repositorio: 
- **ASG:** Configuración del Auto Scaling Group.
- **Database:** Despliega la instancia RDS en las subredes privadas, configura los snapshots y el Multi-AZ.
- **Launch-Template:** Se definen la AMI, el tipo de instancia y el user_data.
- **Load-Balancer:** Application Load Balancer y listener HTTP de entrada.
- **Networking:** Crea VPC, subredes públicas y privadas en diferentes AZ, Internet Gateway y tablas de ruteo.
- **Security-Groups:** Reglas de trafico entre ALB, EC2 y RDS.
- **Target-Group:** Define el grupo destino y los health checks
- **CloudWatch:** Alarmas de monitoreo para detectar instancias *unhealthy* en el ALB, picos de CPU en RDS y el ASG.

Nota: Es necesario contar con permisos de acceso a los 8 repositorios dentro de la organización **ISC-Obligatorio** antes de ejecutar `terraform init`.

## Dependencias

Para poder desplegar el código vamos a precisar las siguientes dependencias:
- unzip
- curl
- aws
- Git
- utils
- Terraform

Para ello debemos ejecutar los siguientes comandos:

### Actualizamos paquetes instalados
```
sudo dnf update -y
```

### AWS
**Chequeo si ya esta instalado / Verifico instalación una vez instalado**
```
aws --version
```

**Instalación**
```
sudo dnf install -y unzip curl

sudo curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"

sudo unzip -o awscliv2.zip

sudo ./aws/install
```

### Git
**Chequeo si ya está instalado / Verifico instalación una vez instalado**
```
git --version
```

**Instalación**
```
sudo dnf install git -y
```

### Terraform
**Chequeo si ya está instalado / Verifico instalación una vez instalado**
```
terraform --version
```

**Instalación**
```
sudo yum install yum-utils -y

sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo

sudo yum install terraform -y
```

## Instructivo de uso

### Git
Primero debemos bajar el repositorio desde GitHub, para ello, primero debemos autenticarnos. Existen varias maneras de hacerlo, en este caso lo haremos con llaves ssh.

Para crear la llave de escribir en mi consola
```
ssh-keygen
```
Puedo agregar parámetros especificando qué tipo de algoritmo quiero que utilice (como por ejemplo "ed25519), aunque no es necesario.
Nos pedirá nombre y ubicación del archivo, frase de contraseña y confirmación de la contraseña. Aquí elegimos como mejor nos parezca (se puede dejar todo por defecto).

Este comando generará una llave pública y una llave privada. La privada no debe salir de nuestro equipo, usaremos la pública para compartir al mundo o, en este caso, con nuestra cuenta de GitHub y realizar el enlace.
Para leer la llave pública podremos utilizar el comando
```
cat /ruta/nombre_archivo.pub
```
Donde "ruta" es donde indicamos que se guarde el archivo, "nombre_archivo" es el nombre que le pusimos y ".pub" es cómo le indicamos que nos muestre la llave pública y no la privada.

Nuestro siguiente paso es ir a nuestro GitHub. Una vez hayamos iniciado sesión, nos dirigiremos a nuestra foto de perfil, seleccionaremos Configuración -> Llaves SSH y GPG -> Nueva llave SSH. Allí escribiremos un título arbitrario y, donde dice "llave", es donde pegaremos el resultado del comando "cat".

Cuando terminemos estos pasos, podemos proceder a bajar el repositorio. Para ello, primero debemos de ir al repositorio "Obligatorio-ISC", dirigirnos al apartado de "código" y seleccionar la pestaña de "SSH". Allí veremos una url que copiaremos. Luego, nos dirigimos a nuestra terminal, nos pararemos en el directorio en el que queremos copiar el repositorio y escribimos lo siguiente:
```
git clone <URL Copiada>
```
Al presionar "enter" el repositorio comenzará a descargarse dentro del directorio. Una vez terminado, podremos confirmar que tengamos todo haciendo un
```
git pull
```
Si nos indica que ya estamos actualizados, podremos continuar.

### AWS

Con el repositorio ya en nuestra máquina local, lo siguiente es crear el archivo para nuestras credenciales de AWS. Para ello debemos iniciar sesión en AWS.
Estando dentro, nos dirigiremos al panel de control y seleccionaremos el laboratorio correspondiente, allí seleccionaremos Módulos -> Laboratorio AWS -> Comenzar laboratorio. Esperamos a que el laboratorio inicie (puede demorar varios minutos).

Cuando el laboratorio inicie, nos permitirá dirigirnos a una pestaña llamada "Detalles AWS", allí aparecera un botón para mostrar (llamado "mostrar") dichas credenciales. Copiamos todo.

Una vez hecho esto, volvemos a nuestra consola y entramos al directorio de nuestro usuario local a la carpeta ".aws" con
```
cd /home/<usuario>/.aws/
```

Nota: Podemos saber el nombre de nuestro usuario con
```
whoami
```

En caso de que no exista el directorio, lo creamos
```
mkdir /home/<usuario>/.aws
```

Allí crearemos un archivo llamado "credentials"
```
vim credentials

ó

vi credentials
```
Cuando el editor de texto se abra, presionaremos la tecla "insert" y pegaremos las credenciales de AWS tal cual las copiamos. Salimos presionando "esc" y escribiendo ":wq"

Nota: Si cambiamos el nombre del "título" de "[default]" por otro, debemos modificar ese mismo nombre en el repositorio (ubicado en Obligatorio-ISC/provider.tf, dentro del módulo provider encontraremos el parámetro 'profile = "default"', allí modificaremos el nombre de "default" al que hayamos elegido).

Al terminar ya estarían las credenciales de AWS listas para usarse.

### Terraform

En este punto ya tenemos todo preparado para lanzar nuestra infraestructura.

Antes que nada entraremos al directorio clonado.
```
cd Obligatorio-ISC
```

Nota: En caso de querer modificar el valor de las variables, ya sea para cambiar de region, modificar bloques CIDR, usuarios y demás, lo podremos hacer desde el archivo "terraform.tfvars".

Nota2: Debo de crear un archivo llamado "credentials.json" en el directorio de trabajo de Terraform (si deseo cambiar el destino del archivo, también debo modificar el path del mismo en "Obligatorio-ISC/main.tf" -> locals). Este archivo definirá mis credenciales para el acceso a la base de datos. El archivo debe de tener el siguiente formato:
```
{
    "username": "<usuario>",
    "password": "<contraseña>"
}
```

La forma de inicializar la infraestructura es la siguiente:

Primero inicializaremos el directorio.
```
terraform init
```

Segundo, corroboraremos que todo esté en órden.
```
terraform validate
```

Si no hay fallas, podremos proceder con la creación de la infraestructura.
```
terraform apply --var-file terraform.tfvars
```
Aquí estaremos diciéndole que despliegue la infraestructura con el valor de las variables que le pasamos mediante el archivo "terraform.tfvars".

Esperamos que todo levante correctamente y ¡listo!
Sabremos que está todo pronto cuando muestre en pantalla 'instances_status = "Healthy"'

Ya tendremos la infraestructura desplegada y el endpoint de acceso debería de desplegarse en pantalla.

Finalmente una vez que se desea dar por terminado con el laboratorio, ejecutaremos el siguiente comando.
```
terraform destroy --var-file terraform.tfvars
```