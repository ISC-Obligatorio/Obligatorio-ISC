# Obligatorio-ISC
#Obligatorio Implementación de soluciones cloud Lopez-Casavalle

# Infraestructura automatizada con terraform

## Descripción del proyecto:

La idea del proyecto es poder desplegar de forma automática, en AWS, una infraestructura capaz de sostener una aplicación web de venta de productos.

La aplicación será desplegada a través de contenedores Docker dentro de las instancias EC2 en AWS. La imagen de los contenedores está basada en la imagen inicial "php:2.2-apache" y haremos un build con la aplicación y configuraciones pertinentes. Esta nueva imagen estará subida a un repositorio público en DockerHUB y es a donde le diremos a nuestras instancias que vayan a buscarla.

Esta debe ser tolerante a fallas, debe poder soportar picos de tráfico, debe estar restringida al máximo (es decir, de toda la infraestructura, solo vamos a poder acceder a las instancias (aplicación) y únicamente mediante nuestro Load Balancer) y deberá tener uns solución de respaldos.

Para lograr nuestro objetivo, los servicios de AWS a implementar serán los siguientes:
- VPC
- Subnets públicas y privadas asociadas a Availability Zones diferentes
- Internet Gateway
- Load Balancer
- Launch Template (Instancias EC2 (t3.micro))
- Target Group
- Auto Scaling Group
- RDS
- RDS Snapshots
- Security Groups

NOTA:
Se comprobó el funcionamiento del repositorio en las distribuciones de Linux NixOS y CentOS Stream 9. La documentación está basada en CentOS Stream 9 (arquitectura x86_64).

## Diagrama de arquitectura

![](Diagrama_aws.png)

## Datos de la infraestructura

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

## Dependencias

Para poder despelgar el código vamos a precisar las siguientes dependencias:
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
