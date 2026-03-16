------------------------------------------------
-- Asistente Médico - Solar2D (main.lua)
------------------------------------------------

display.setStatusBar(display.HiddenStatusBar)

local widget = require("widget")
local media = require("media")

local cx, cy = display.contentCenterX, display.contentCenterY
local W, H  = display.contentWidth, display.contentHeight

------------------------------------------------
-- Fondo blanco TOTAL
------------------------------------------------

display.setDefault("background", 1,1,1)

local fondo = display.newRect(cx, cy, W, H)
fondo:setFillColor(1,1,1)

------------------------------------------------
-- Texto inicial
------------------------------------------------

local texto = display.newText({
    text = "Selecciona una emergencia para obtener ayuda.",
    x = cx,
    y = 60,
    width = W - 40,
    font = native.systemFont,
    fontSize = 18,
    align = "center"
})
texto:setFillColor(0,0,0)

------------------------------------------------
-- ScrollView
------------------------------------------------

local scrollView = widget.newScrollView({
    x = cx,
    y = cy + 40,
    width = W,
    height = H - 80,

    scrollWidth = W,
    scrollHeight = 1200,

    horizontalScrollDisabled = true,
    isBounceEnabled = true,

    backgroundColor = {1,1,1}
})

------------------------------------------------
-- Función para reproducir video
------------------------------------------------

local function reproducirVideo(nombreVideo)

    local path = system.pathForFile(nombreVideo, system.ResourceDirectory)

    if not path then
        native.showAlert("Error", "No se encontró "..nombreVideo, {"OK"})
        return
    end

    media.playVideo(nombreVideo, system.ResourceDirectory, true)

end

------------------------------------------------
-- Mostrar instrucciones
------------------------------------------------

local function mostrarInstrucciones(titulo, mensaje, video)

    local function listener(event)

        if event.action == "clicked" then
            reproducirVideo(video)
        end

    end

    native.showAlert(titulo, mensaje, {"Ver Video"}, listener)

end

------------------------------------------------
-- Crear botones
------------------------------------------------

local function crearBoton(titulo, x, y, imagen, mensaje, video)

    local boton = widget.newButton({

        label = titulo,
        x = x,
        y = y,

        width = 240,
        height = 60,

        shape = "roundedRect",
        cornerRadius = 10,

        fillColor =
        {
            default = {0.2,0.6,1},
            over = {0.1,0.4,0.8}
        },

        labelColor =
        {
            default = {1,1,1},
            over = {1,1,1}
        },

        fontSize = 16,

        onRelease = function()

            mostrarInstrucciones(titulo, mensaje, video)

            return true

        end
    })

    scrollView:insert(boton)

    local icono = display.newImageRect(imagen, 40, 40)

    icono.x = x - 100
    icono.y = y

    scrollView:insert(icono)

end

------------------------------------------------
-- Botones de emergencias
------------------------------------------------

crearBoton(
"RCP",
cx,
80,
"icon_rcp.png",
"1. Verifica si no respira.\n2. Llama al 911.\n3. Realiza compresiones.",
"RCP.mp4"
)

crearBoton(
"Heridas",
cx,
150,
"icon_corte.png",
"1. Lava la herida.\n2. Presiona para detener sangrado.\n3. Coloca una venda.",
"HERIDA.mp4"
)

crearBoton(
"Quemaduras",
cx,
220,
"icon_quemadura.png",
"1. Coloca agua fría.\n2. No revientes ampollas.",
"QUEMADURA.mp4"
)

crearBoton(
"Asfixia",
cx,
290,
"icon_atragantamiento.png",
"Golpea la espalda.\nAplica maniobra de Heimlich.",
"ASIFIXIA.mp4"
)

crearBoton(
"Desmayo",
cx,
360,
"icon_desmayo.png",
"Acuesta a la persona.\nLevanta las piernas.",
"DESMAYO.mp4"
)

crearBoton(
"Estrés",
cx,
430,
"icon_estres.png",
"Respira profundo.\nMantén la calma.",
"ESTRES.mp4"
)

crearBoton(
"Picadura",
cx,
500,
"icon_mosquito.png",
"Lava la zona.\nNo rascar.",
"PICADURA.mp4"
)

------------------------------------------------
-- Números de emergencia
------------------------------------------------

local function mostrarNumerosEmergencia()

    local mensaje =
    "Emergencias: 911\nCruz Roja: 55 53 95 11 11\nBomberos: 800 46 23 63 46\nLOCATEL: 55 56 58 11 11"

    native.showAlert("Emergencias", mensaje, {"OK"})

end

local botonEmergencia = widget.newButton({

    label = "Números de Emergencia",

    x = cx,
    y = 580,

    width = 260,
    height = 60,

    shape = "roundedRect",
    cornerRadius = 10,

    fillColor =
    {
        default = {1,0,0},
        over = {0.8,0,0}
    },

    labelColor =
    {
        default = {1,1,1},
        over = {1,1,1}
    },

    fontSize = 16,

    onRelease = function()

        mostrarNumerosEmergencia()

        return true

    end
})

scrollView:insert(botonEmergencia)