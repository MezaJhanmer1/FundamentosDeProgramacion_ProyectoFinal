Algoritmo SEDAPAL_MESA_DE_PARTES_DIGITAL

    // SEDAPAL - MESA DE PARTES DIGITAL
    // Version PSeInt (.psc)
    // Nota: la carga y el guardado son simulados. Los datos se pierden al cerrar
    // el programa. Esta version no lee ni escribe archivos JSON.

    Definir opcion, perfil, posicion Como Entero
    Definir total_usuarios, total_expedientes, total_dni Como Entero
    Definir sesion Como Logico
    Definir LIMITE_ADMIN, LIMITE_PERSONA Como Entero

    Dimension usuarios[100,7]
    Dimension base_dni[500,5]
    Dimension expedientes[500,12]
    Dimension cantidad_por_usuario[100]

    total_usuarios <- 0
    total_expedientes <- 0
    total_dni <- 0
    LIMITE_ADMIN <- 100
    LIMITE_PERSONA <- 10
    sesion <- Falso

    Cargar_Usuarios()
    Cargar_Base_DNI()
    Cargar_Expedientes()

    // Datos de prueba para poder probar el registro.
    // Se pueden quitar cuando se incorporen datos reales.
    total_dni <- 2
    base_dni[1,1] <- "11111111"
    base_dni[1,2] <- "ANA"
    base_dni[1,3] <- "TORRES"
    base_dni[1,4] <- "10/05/2024"
    base_dni[1,5] <- "5"
    base_dni[2,1] <- "22222222"
    base_dni[2,2] <- "JUAN"
    base_dni[2,3] <- "PEREZ"
    base_dni[2,4] <- "15/08/2023"
    base_dni[2,5] <- "8"

    Repetir
        Limpiar Pantalla
        Escribir "======================================"
        Escribir " SEDAPAL - MESA DE PARTES DIGITAL"
        Escribir "======================================"
        Escribir "1. Iniciar sesion"
        Escribir "2. Crear nuevo usuario"
        Escribir "3. Recuperar contrasena"
        Escribir "4. Salir"
        Escribir "Seleccione una opcion:"
        Leer opcion

        Segun opcion Hacer
            1:
                sesion <- Iniciar_Sesion(posicion)
                Si sesion Entonces
                    perfil <- ConvertirANumero(usuarios[posicion,7])
                    Si perfil = 2 Entonces
                        Menu_Administrador(posicion)
                    SiNo
                        Menu_Persona_Natural(posicion)
                    FinSi
                FinSi
            2:
                Registrar_Usuario()
            3:
                Recuperar_Contrasena()
            4:
                Guardar_Usuarios()
                Guardar_Expedientes()
                Guardar_Base_DNI()
                Escribir "Sistema finalizado."
            De Otro Modo:
                Escribir "Opcion incorrecta."
        FinSegun

        Si opcion <> 4 Entonces
            Esperar Tecla
        FinSi
    Hasta Que opcion = 4
FinAlgoritmo


SubProceso Registrar_Usuario()
    Definir dni, nombres, apellidos Como Cadena
    Definir telefono, correo, clave, dato_validacion Como Cadena
    Definir posicion_dni Como Entero

    Escribir "===== REGISTRO DE USUARIO ====="
    Escribir "Ingrese DNI:"
    Leer dni

    Si Validar_DNI(dni) = Falso Entonces
        Escribir "DNI incorrecto."
    SiNo
        Si Buscar_Usuario(dni) <> 0 Entonces
            Escribir "El usuario ya existe."
        SiNo
            posicion_dni <- Buscar_Registro_DNI(dni)
            Si posicion_dni = 0 Entonces
                Escribir "DNI no encontrado en la base simulada."
            SiNo
                Escribir "Ingrese nombres:"
                Leer nombres
                Escribir "Ingrese apellidos:"
                Leer apellidos
                Escribir "Ingrese telefono:"
                Leer telefono
                Escribir "Ingrese correo:"
                Leer correo

                Si Validar_Correo(correo) = Falso Entonces
                    Escribir "Correo incorrecto."
                SiNo
                    Si Validar_Telefono(telefono) = Falso Entonces
                        Escribir "Telefono incorrecto."
                    SiNo
                        Escribir "Ingrese fecha de emision o numero verificador:"
                        Leer dato_validacion
                        Si Validar_Datos_DNI(dni,dato_validacion) Entonces
                            Escribir "Ingrese contrasena:"
                            Leer clave
                            Si clave <> "" Entonces
                                Si total_usuarios < 100 Entonces
                                    total_usuarios <- total_usuarios + 1
                                    usuarios[total_usuarios,1] <- dni
                                    usuarios[total_usuarios,2] <- nombres
                                    usuarios[total_usuarios,3] <- apellidos
                                    usuarios[total_usuarios,4] <- telefono
                                    usuarios[total_usuarios,5] <- correo
                                    usuarios[total_usuarios,6] <- clave
                                    usuarios[total_usuarios,7] <- "1"
                                    cantidad_por_usuario[total_usuarios] <- 0
                                    Guardar_Usuarios()
                                    Escribir "Usuario registrado correctamente."
                                SiNo
                                    Escribir "La base de usuarios esta llena."
                                FinSi
                            SiNo
                                Escribir "Contrasena vacia."
                            FinSi
                        SiNo
                            Escribir "Los datos de identidad no coinciden."
                        FinSi
                    FinSi
                FinSi
            FinSi
        FinSi
    FinSi
FinSubProceso


Funcion resultado <- Iniciar_Sesion(posicion Por Referencia)
    Definir dni, clave Como Cadena
    resultado <- Falso
    posicion <- 0
    Escribir "===== INICIAR SESION ====="
    Escribir "Ingrese DNI:"
    Leer dni
    Escribir "Ingrese contrasena:"
    Leer clave
    posicion <- Buscar_Usuario(dni)

    Si posicion = 0 Entonces
        Escribir "Usuario no encontrado."
    SiNo
        Si usuarios[posicion,6] = clave Entonces
            Escribir "Bienvenido al sistema."
            resultado <- Verdadero
        SiNo
            Escribir "Contrasena incorrecta."
        FinSi
    FinSi
FinFuncion


SubProceso Recuperar_Contrasena()
    Definir dni, verificador, fecha, nueva_clave Como Cadena
    Definir posicion Como Entero

    Escribir "===== RECUPERAR CONTRASENA ====="
    Escribir "Ingrese DNI:"
    Leer dni
    posicion <- Buscar_Usuario(dni)

    Si posicion = 0 Entonces
        Escribir "Usuario no encontrado."
    SiNo
        Escribir "Ingrese numero verificador:"
        Leer verificador
        Escribir "Ingrese fecha de emision:"
        Leer fecha
        Si Validar_Identidad_Recuperacion(dni,verificador,fecha) Entonces
            Escribir "Ingrese nueva contrasena:"
            Leer nueva_clave
            Si nueva_clave <> "" Entonces
                usuarios[posicion,6] <- nueva_clave
                Guardar_Usuarios()
                Escribir "Contrasena actualizada correctamente."
            SiNo
                Escribir "La contrasena no puede estar vacia."
            FinSi
        SiNo
            Escribir "No se pudo validar la identidad."
        FinSi
    FinSi
FinSubProceso


SubProceso Menu_Administrador(posicion)
    Definir opcion Como Entero
    Repetir
        Limpiar Pantalla
        Escribir "========= MENU ADMINISTRADOR ========="
        Escribir "1. Registrar expediente"
        Escribir "2. Mostrar todos los expedientes"
        Escribir "3. Buscar expediente"
        Escribir "4. Actualizar estado"
        Escribir "5. Ordenar por prioridad"
        Escribir "6. Registrar respuesta de cita"
        Escribir "7. Agregar DNI a la base de datos"
        Escribir "8. Cerrar sesion"
        Leer opcion
        Segun opcion Hacer
            1: Registrar_Expediente(posicion)
            2: Mostrar_Expedientes()
            3: Buscar_Expediente()
            4: Actualizar_Estado()
            5: Ordenar_Prioridad()
            6: Registrar_Respuesta_Cita()
            7: Agregar_DNI()
            8: Escribir "Sesion finalizada."
            De Otro Modo: Escribir "Opcion incorrecta."
        FinSegun
        Si opcion <> 8 Entonces
            Esperar Tecla
        FinSi
    Hasta Que opcion = 8
FinSubProceso


SubProceso Menu_Persona_Natural(posicion)
    Definir opcion Como Entero
    Repetir
        Limpiar Pantalla
        Escribir "======= MENU PERSONA NATURAL ======="
        Escribir "1. Registrar expediente"
        Escribir "2. Mostrar mis expedientes"
        Escribir "3. Buscar mi expediente"
        Escribir "4. Cerrar sesion"
        Leer opcion
        Segun opcion Hacer
            1: Registrar_Expediente(posicion)
            2: Mostrar_Mis_Expedientes(posicion)
            3: Buscar_Mi_Expediente(posicion)
            4: Escribir "Sesion finalizada."
            De Otro Modo: Escribir "Opcion incorrecta."
        FinSegun
        Si opcion <> 4 Entonces
            Esperar Tecla
        FinSi
    Hasta Que opcion = 4
FinSubProceso


SubProceso Registrar_Expediente(posicion_usuario)
    Definir tramite, descripcion, distrito, fecha, prioridad, codigo Como Cadena
    Definir opcion_tramite, opcion_prioridad, limite Como Entero

    Si usuarios[posicion_usuario,7] = "2" Entonces
        limite <- LIMITE_ADMIN
    SiNo
        limite <- LIMITE_PERSONA
    FinSi

    Si cantidad_por_usuario[posicion_usuario] >= limite Entonces
        Escribir "Alcanzo el limite de expedientes permitidos."
    SiNo
        Si total_expedientes >= 500 Entonces
            Escribir "Base de expedientes llena."
        SiNo
            Escribir "===== REGISTRAR EXPEDIENTE ====="
            Escribir "1. Queja y reclamo"
            Escribir "2. Solicitud"
            Escribir "3. Consulta"
            Leer opcion_tramite
            Segun opcion_tramite Hacer
                1: tramite <- "Queja y reclamo"
                2: tramite <- "Solicitud"
                3: tramite <- "Consulta"
                De Otro Modo: tramite <- ""
            FinSegun

            Si tramite = "" Entonces
                Escribir "Tipo de tramite incorrecto."
            SiNo
                Escribir "Ingrese descripcion:"
                Leer descripcion
                Escribir "Ingrese distrito:"
                Leer distrito
                Escribir "Ingrese fecha (DD/MM/AAAA):"
                Leer fecha

                Si descripcion = "" O distrito = "" O Validar_Fecha(fecha) = Falso Entonces
                    Escribir "Datos incorrectos."
                SiNo
                    Escribir "Prioridad:"
                    Escribir "1. Alta"
                    Escribir "2. Media"
                    Escribir "3. Baja"
                    Leer opcion_prioridad
                    Segun opcion_prioridad Hacer
                        1: prioridad <- "Alta"
                        2: prioridad <- "Media"
                        3: prioridad <- "Baja"
                        De Otro Modo: prioridad <- ""
                    FinSegun

                    Si prioridad <> "" Entonces
                        total_expedientes <- total_expedientes + 1
                        codigo <- Generar_Codigo(total_expedientes)
                        expedientes[total_expedientes,1] <- codigo
                        expedientes[total_expedientes,2] <- usuarios[posicion_usuario,1]
                        expedientes[total_expedientes,3] <- usuarios[posicion_usuario,2]
                        expedientes[total_expedientes,4] <- usuarios[posicion_usuario,3]
                        expedientes[total_expedientes,5] <- usuarios[posicion_usuario,4]
                        expedientes[total_expedientes,6] <- usuarios[posicion_usuario,5]
                        expedientes[total_expedientes,7] <- tramite
                        expedientes[total_expedientes,8] <- descripcion
                        expedientes[total_expedientes,9] <- distrito
                        expedientes[total_expedientes,10] <- fecha
                        expedientes[total_expedientes,11] <- "Pendiente"
                        expedientes[total_expedientes,12] <- prioridad
                        cantidad_por_usuario[posicion_usuario] <- cantidad_por_usuario[posicion_usuario] + 1
                        Guardar_Expedientes()
                        Escribir "Expediente registrado."
                        Escribir "Codigo: ", codigo
                    SiNo
                        Escribir "Prioridad incorrecta."
                    FinSi
                FinSi
            FinSi
        FinSi
    FinSi
FinSubProceso


SubProceso Mostrar_Expedientes()
    Definir i Como Entero
    Si total_expedientes = 0 Entonces
        Escribir "No hay expedientes registrados."
    SiNo
        Para i <- 1 Hasta total_expedientes Hacer
            Escribir "Codigo: ", expedientes[i,1]
            Escribir "DNI: ", expedientes[i,2]
            Escribir "Nombre: ", expedientes[i,3]
            Escribir "Apellido: ", expedientes[i,4]
            Escribir "Tramite: ", expedientes[i,7]
            Escribir "Descripcion: ", expedientes[i,8]
            Escribir "Fecha: ", expedientes[i,10]
            Escribir "Estado: ", expedientes[i,11]
            Escribir "Prioridad: ", expedientes[i,12]
            Escribir "--------------------------------"
        FinPara
    FinSi
FinSubProceso


SubProceso Mostrar_Mis_Expedientes(posicion)
    Definir i, encontrados Como Entero
    encontrados <- 0
    Para i <- 1 Hasta total_expedientes Hacer
        Si expedientes[i,2] = usuarios[posicion,1] Entonces
            encontrados <- encontrados + 1
            Escribir "Codigo: ", expedientes[i,1]
            Escribir "Tramite: ", expedientes[i,7]
            Escribir "Estado: ", expedientes[i,11]
            Escribir "Prioridad: ", expedientes[i,12]
            Escribir "-------------------------------"
        FinSi
    FinPara
    Si encontrados = 0 Entonces
        Escribir "No tiene expedientes registrados."
    FinSi
FinSubProceso


SubProceso Buscar_Expediente()
    Definir codigo Como Cadena
    Definir i, encontrado Como Entero
    encontrado <- 0
    Escribir "Ingrese codigo del expediente:"
    Leer codigo
    Para i <- 1 Hasta total_expedientes Hacer
        Si expedientes[i,1] = codigo Entonces
            encontrado <- i
        FinSi
    FinPara
    Si encontrado <> 0 Entonces
        Escribir "Codigo: ", expedientes[encontrado,1]
        Escribir "DNI: ", expedientes[encontrado,2]
        Escribir "Nombre: ", expedientes[encontrado,3]
        Escribir "Tramite: ", expedientes[encontrado,7]
        Escribir "Descripcion: ", expedientes[encontrado,8]
        Escribir "Estado: ", expedientes[encontrado,11]
        Escribir "Prioridad: ", expedientes[encontrado,12]
    SiNo
        Escribir "Expediente no encontrado."
    FinSi
FinSubProceso


SubProceso Buscar_Mi_Expediente(posicion)
    Definir codigo Como Cadena
    Definir i, encontrado Como Entero
    encontrado <- 0
    Escribir "Ingrese codigo:"
    Leer codigo
    Para i <- 1 Hasta total_expedientes Hacer
        Si expedientes[i,1] = codigo Y expedientes[i,2] = usuarios[posicion,1] Entonces
            encontrado <- i
        FinSi
    FinPara
    Si encontrado <> 0 Entonces
        Escribir "Codigo: ", expedientes[encontrado,1]
        Escribir "Tramite: ", expedientes[encontrado,7]
        Escribir "Estado: ", expedientes[encontrado,11]
        Escribir "Prioridad: ", expedientes[encontrado,12]
    SiNo
        Escribir "Expediente no encontrado o no pertenece a su usuario."
    FinSi
FinSubProceso


SubProceso Actualizar_Estado()
    Definir codigo, estado Como Cadena
    Definir i, encontrado, opcion_estado Como Entero
    encontrado <- 0
    Escribir "Ingrese codigo:"
    Leer codigo
    Para i <- 1 Hasta total_expedientes Hacer
        Si expedientes[i,1] = codigo Entonces
            encontrado <- i
        FinSi
    FinPara

    Si encontrado = 0 Entonces
        Escribir "Expediente no encontrado."
    SiNo
        Escribir "1. Pendiente"
        Escribir "2. En proceso"
        Escribir "3. Atendido"
        Leer opcion_estado
        Segun opcion_estado Hacer
            1: estado <- "Pendiente"
            2: estado <- "En proceso"
            3: estado <- "Atendido"
            De Otro Modo: estado <- ""
        FinSegun
        Si estado <> "" Entonces
            expedientes[encontrado,11] <- estado
            Guardar_Expedientes()
            Escribir "Estado actualizado correctamente."
        SiNo
            Escribir "Estado incorrecto."
        FinSi
    FinSi
FinSubProceso


SubProceso Ordenar_Prioridad()
    Definir i, j, k Como Entero
    Definir auxiliar Como Cadena
    Definir cambiar Como Logico

    Para i <- 1 Hasta total_expedientes - 1 Hacer
        Para j <- 1 Hasta total_expedientes - i Hacer
            cambiar <- Falso
            Si expedientes[j,12] = "Baja" Entonces
                cambiar <- Verdadero
            SiNo
                Si expedientes[j,12] = "Media" Y expedientes[j+1,12] = "Alta" Entonces
                    cambiar <- Verdadero
                FinSi
            FinSi
            Si cambiar Entonces
                Para k <- 1 Hasta 12 Hacer
                    auxiliar <- expedientes[j,k]
                    expedientes[j,k] <- expedientes[j+1,k]
                    expedientes[j+1,k] <- auxiliar
                FinPara
            FinSi
        FinPara
    FinPara
    Guardar_Expedientes()
    Escribir "Expedientes ordenados por prioridad."
FinSubProceso


SubProceso Registrar_Respuesta_Cita()
    Definir codigo, fecha, mensaje Como Cadena
    Definir i, encontrado Como Entero
    encontrado <- 0
    Escribir "Ingrese codigo del expediente:"
    Leer codigo
    Para i <- 1 Hasta total_expedientes Hacer
        Si expedientes[i,1] = codigo Entonces
            encontrado <- i
        FinSi
    FinPara

    Si encontrado = 0 Entonces
        Escribir "Expediente no encontrado."
    SiNo
        Escribir "Ingrese fecha de cita (DD/MM/AAAA):"
        Leer fecha
        Si Validar_Fecha_Cita(fecha) Entonces
            Escribir "Ingrese mensaje de respuesta:"
            Leer mensaje
            Si mensaje <> "" Entonces
                Escribir "Simulando envio de correo..."
                Escribir "Destinatario: ", expedientes[encontrado,6]
                Escribir "Fecha de cita: ", fecha
                Escribir "Mensaje: ", mensaje
                expedientes[encontrado,11] <- "Atendido"
                Guardar_Expedientes()
                Escribir "Respuesta registrada correctamente."
            SiNo
                Escribir "El mensaje no puede estar vacio."
            FinSi
        SiNo
            Escribir "Fecha de cita incorrecta."
        FinSi
    FinSi
FinSubProceso


SubProceso Agregar_DNI()
    Definir dni, nombres, apellidos, fecha_emision, verificador Como Cadena
    Escribir "===== AGREGAR DNI ====="
    Si total_dni >= 500 Entonces
        Escribir "La base de DNI esta llena."
    SiNo
        Escribir "Ingrese DNI:"
        Leer dni
        Si Validar_DNI(dni) Entonces
            Si Buscar_Registro_DNI(dni) = 0 Entonces
                Escribir "Ingrese nombres:"
                Leer nombres
                Escribir "Ingrese apellidos:"
                Leer apellidos
                Escribir "Fecha de emision:"
                Leer fecha_emision
                Escribir "Numero verificador:"
                Leer verificador
                Si Validar_Fecha(fecha_emision) Y verificador <> "" Entonces
                    total_dni <- total_dni + 1
                    base_dni[total_dni,1] <- dni
                    base_dni[total_dni,2] <- nombres
                    base_dni[total_dni,3] <- apellidos
                    base_dni[total_dni,4] <- fecha_emision
                    base_dni[total_dni,5] <- verificador
                    Guardar_Base_DNI()
                    Escribir "DNI agregado correctamente."
                SiNo
                    Escribir "Fecha o numero verificador incorrecto."
                FinSi
            SiNo
                Escribir "El DNI ya existe."
            FinSi
        SiNo
            Escribir "DNI incorrecto."
        FinSi
    FinSi
FinSubProceso


Funcion posicion <- Buscar_Usuario(dni)
    Definir i Como Entero
    posicion <- 0
    Para i <- 1 Hasta total_usuarios Hacer
        Si usuarios[i,1] = dni Entonces
            posicion <- i
        FinSi
    FinPara
FinFuncion


Funcion posicion <- Buscar_Registro_DNI(dni)
    Definir i Como Entero
    posicion <- 0
    Para i <- 1 Hasta total_dni Hacer
        Si base_dni[i,1] = dni Entonces
            posicion <- i
        FinSi
    FinPara
FinFuncion


Funcion resultado <- Consultar_RENIEC(dni)
    resultado <- Buscar_Registro_DNI(dni) <> 0
FinFuncion


Funcion resultado <- Validar_Datos_DNI(dni,dato)
    Definir posicion_dni Como Entero
    resultado <- Falso
    posicion_dni <- Buscar_Registro_DNI(dni)
    Si posicion_dni <> 0 Entonces
        Si base_dni[posicion_dni,4] = dato O base_dni[posicion_dni,5] = dato Entonces
            resultado <- Verdadero
        FinSi
    FinSi
FinFuncion


Funcion resultado <- Validar_Identidad_Recuperacion(dni,verificador,fecha)
    Definir posicion_dni Como Entero
    resultado <- Falso
    posicion_dni <- Buscar_Registro_DNI(dni)
    Si posicion_dni <> 0 Entonces
        Si base_dni[posicion_dni,5] = verificador Y base_dni[posicion_dni,4] = fecha Entonces
            resultado <- Verdadero
        FinSi
    FinSi
FinFuncion


Funcion resultado <- Validar_DNI(dni)
    resultado <- Falso
    Si Longitud(dni) = 8 Y EsNumero(dni) Entonces
        resultado <- Verdadero
    FinSi
FinFuncion


Funcion resultado <- Validar_Correo(correo)
    Definir posicion_arroba, posicion_punto Como Entero
    resultado <- Falso
    posicion_arroba <- BuscarCaracter(correo,"@")
    posicion_punto <- BuscarCaracter(correo,".")
    Si posicion_arroba > 1 Y posicion_punto > posicion_arroba + 1 Y posicion_punto < Longitud(correo) Entonces
        resultado <- Verdadero
    FinSi
FinFuncion


Funcion resultado <- Validar_Telefono(telefono)
    resultado <- Falso
    Si Longitud(telefono) = 9 Y EsNumero(telefono) Entonces
        resultado <- Verdadero
    FinSi
FinFuncion


Funcion resultado <- Validar_Fecha(fecha)
    Definir dia, mes, anio Como Entero
    resultado <- Falso
    Si Longitud(fecha) = 10 Entonces
        Si SubCadena(fecha,3,3) = "/" Y SubCadena(fecha,6,6) = "/" Entonces
            Si EsNumero(SubCadena(fecha,1,2)) Y EsNumero(SubCadena(fecha,4,5)) Y EsNumero(SubCadena(fecha,7,10)) Entonces
                dia <- ConvertirANumero(SubCadena(fecha,1,2))
                mes <- ConvertirANumero(SubCadena(fecha,4,5))
                anio <- ConvertirANumero(SubCadena(fecha,7,10))
                Si anio >= 2026 Y anio <= 2100 Entonces
                    Si mes >= 1 Y mes <= 12 Entonces
                        Si dia >= 1 Y dia <= Dias_Del_Mes(mes,anio) Entonces
                            resultado <- Verdadero
                        FinSi
                    FinSi
                FinSi
            FinSi
        FinSi
    FinSi
FinFuncion


Funcion resultado <- Dias_Del_Mes(mes,anio)
    Segun mes Hacer
        1,3,5,7,8,10,12:
            resultado <- 31
        4,6,9,11:
            resultado <- 30
        2:
            Si (anio MOD 400 = 0) O ((anio MOD 4 = 0) Y (anio MOD 100 <> 0)) Entonces
                resultado <- 29
            SiNo
                resultado <- 28
            FinSi
        De Otro Modo:
            resultado <- 0
    FinSegun
FinFuncion


Funcion resultado <- Validar_Fecha_Cita(fecha)
    resultado <- Validar_Fecha(fecha)
FinFuncion


Funcion codigo <- Generar_Codigo(numero)
    Definir numero_texto Como Cadena
    Si numero < 10 Entonces
        numero_texto <- "000" + ConvertirATexto(numero)
    SiNo
        Si numero < 100 Entonces
            numero_texto <- "00" + ConvertirATexto(numero)
        SiNo
            Si numero < 1000 Entonces
                numero_texto <- "0" + ConvertirATexto(numero)
            SiNo
                numero_texto <- ConvertirATexto(numero)
            FinSi
        FinSi
    FinSi
    codigo <- "SED-" + numero_texto
FinFuncion


Funcion resultado <- EsNumero(cadena)
    Definir i Como Entero
    Definir caracter Como Cadena
    resultado <- Verdadero
    Si Longitud(cadena) = 0 Entonces
        resultado <- Falso
    SiNo
        Para i <- 1 Hasta Longitud(cadena) Hacer
            caracter <- SubCadena(cadena,i,i)
            Si caracter < "0" O caracter > "9" Entonces
                resultado <- Falso
            FinSi
        FinPara
    FinSi
FinFuncion


Funcion posicion <- BuscarCaracter(cadena, caracter)
    Definir i Como Entero
    posicion <- 0
    Para i <- 1 Hasta Longitud(cadena) Hacer
        Si posicion = 0 Y SubCadena(cadena,i,i) = caracter Entonces
            posicion <- i
        FinSi
    FinPara
FinFuncion


// PSeInt no carga ni guarda JSON de forma directa en esta version.
// Estos subprocesos son simulaciones y no conservan datos al cerrar.

SubProceso Cargar_Usuarios()
    Escribir "Carga de usuarios simulada."
FinSubProceso

SubProceso Cargar_Base_DNI()
    Escribir "Carga de base DNI simulada."
FinSubProceso

SubProceso Cargar_Expedientes()
    Escribir "Carga de expedientes simulada."
FinSubProceso

SubProceso Guardar_Usuarios()
    Escribir "Guardado de usuarios simulado."
FinSubProceso

SubProceso Guardar_Base_DNI()
    Escribir "Guardado de base DNI simulado."
FinSubProceso

SubProceso Guardar_Expedientes()
    Escribir "Guardado de expedientes simulado."
FinSubProceso
