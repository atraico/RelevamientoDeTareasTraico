# 📋 Relevamiento de Incidencias, Tareas e Infraestructura
## Videos: https://drive.google.com/drive/folders/1qOOkaiXRFnYW-UbZGHk0L9tEJyw3udGi
## 🚨 Incidencias Nivel 0

| Incidencia / Tarea | Referencia / Contacto / Canal | Notas |
| :--- | :--- | :--- |
| **Reinicios Planet Press en EPEC** | `Zendesk #7101` | - |
| **Cambios en formulario papel/digital ECOGAS** | Email - `Requerimiento #62253` | - |
| **Pedidos de AVD históricos** | `Zendesk #6629` | Relevado por Sergio Vergarruti |
| **Pedidos de informes BIF diarios** | EMA/MailExpress | - |
| **Problemas de generación papel** | Tini | - |
| **Problemas de emisión papel** | Tini | Relacionado a la generación papel, pero no son conceptos iguales |
| **Problemas envío automático Airflow** | Tini / Marian / Telegram | Scope propio: desde Airflow al servidor de envío |
| **Corte de luz (inicio y control de procesos)** | Telegram | Verificación del correcto inicio de procesos |
| **Wordpress** | Cambios y mostrar Lightsaik | -- |

### 👥 Atención a pedidos y consultas puntuales
* **Jorge Cuatro:** Envío mensual de información de certificación papel Cuyo.
* **Horacio:** Pedidos puntuales.
* **Cuatro:** Pedidos sobre emisiones.
* **EPEC (Victoria / Juan Cruz):** Reinicios de Planet Press (ya contemplado arriba) y atención de integración **Thuban** en Planet.
* **Mailexpress:** Consultas sobre envíos BIF (puede solicitar envíos antiguos o similares).

---

## 📅 Tareas Diarias

* [ ] Envío por EMA / MailExpress de informes **BIFE**.

---

## 🖥️ Información a Relevar

### 🌐 Redes y Seguridad
* **pfSense**
  * **VPN - FAQ:** Alta, baja y modificación (Eli), análisis de anomalías, etc.
  * **Firewall:** Vista general de problemas, bloqueo de IPs.
  * **NO-IP:** Resolución de problema típico.
* **Switch**
  * Relevamiento básico (lo justo y necesario).

### 🔧 Hardware, Backups y Energía
* **Servidores DELL**
  * Discos y hardware ("fierro").
  * iDRAC.
  * FAQ.
* **Veeam**
  * Restore de VMs (cómo traer un resguardo a una VM).
  * Cómo interactúa con el resto de la infraestructura.
* **UPS + Raspberry Pi**
  * **Telegram:** Interpretación de los mensajes de error.
  * Análisis del estado de la UPS y monitoreo general.

### ☁️ Virtualización (VMware) y Servidores
* **Gestión general de VMware:**
  * Puntos a analizar.
  * Gestión de Máquinas Virtuales (encendido, apagado, clonación, backup).
  * Vencimientos de claves de red.
  * Encendido de servicios en VMs (Connect Server, servidor 76, portal operador, Airflow, etc.).

#### Detalle de Servidores
* **`DXUSWEB01`**
  * Portal operador local: `http://172.16.10.104:8090/login`
* **`DXWS2019AD01`**
  * Connect: generación de aviso de deuda papel (proceso comentado por Sergio Vergarruti).
  * Connect: generación de remito, rótulo, anexo y LCI.
  * *(Revisar si falta relevar algo importante en este servidor).*
* **`DXWS2012OPERA01`**
  * Servidor de operaciones para generación papel/control y generación de *EMISIÓN*.
  * No contiene procesos activos; es de uso administrativo.
* **`DXWS201976`** *(Connect TRONCAL — todo pasa por acá)*
  * **Inciso:** Explicar depurado/borrado de emisión papel en 76 + base de datos.
  * Generación de emisiones papel.
  * Envíos digitales de todos los servicios de **ECOGAS** (excepto mora y vencimiento).
  * Envíos digitales de todos los servicios de **AACC**.
  * Procesos de captura de archivos FTP para generación de remitos.
  * Servicio de comunicación entre Portal Operador Local y Planet Press.
* **`DXWS7VBPROD`**
  * Generación de papel *(DEPRECADO: si se importa la info desde `DXWS2019DESA`, donde está el proceso productivo, se puede dejar operativo)*.
  * Servidor de generación de formularios PostScript y formularios ECOGAS.
* **`DXWS2019DESA`**
  * Grafana + Prometheus.
  * Gitea.
  * Generación de papel actualizado.
* **`DXBOTAIRFLOW`**
  * **Airflow:** Automatización de envío al servidor 76 de avisos de deuda digital + deuda NEC.
  * Otras automatizaciones.

### 🔌 Conexión a Clientes
* Relevamiento de accesos y métodos de pasaje de archivos/datos de un lugar a otro.
* **EPEC**
  * Cambios de contraseña de acceso a VPN + Authenticator *(NORMALIZAR: pedir email + celular por usuario)*.
  * Reinicio de servicios / `CONSULTAFACTURA`.
  * Cambio de formularios (PROD / DESA).
  * **Thuban:** Cambios en proceso de consulta y generación de PDF carátula.
* **ECOGAS**
  * Cambios de contraseña de acceso a VPN + Authenticator *(NORMALIZAR: pedir email + celular por usuario)*.
  * Cambios de formularios.
  * Ingreso a DESA / PROD Libros *(solo para verificar funcionamiento, NO código; desarrollo transferido por Sergio Vergarruti)*.

---

## 🧹 Pendientes de Desvinculación (Cosas a sacarme)

* [ ] **Normalizar acceso a VPN en ECOGAS y EPEC:** Actualmente ambos accesos están anclados a mi número de teléfono. --> 
* [ ] **Normalizar envíos de reportes con mi email:**
  * [ ] Airflow
  * [ ] Servidor 76 (`DXWS201976`)
  * [ ] Grafana
* [ ] **Cambiar bot de Telegram:** Actualmente está asociado a mi nombre y número de teléfono. -->nehuen
* [ ]  **AGREGAR GENTE A LA VPN+TRANSFE.**
