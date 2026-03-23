local screen = {guiGetScreenSize()} local x, y = (screen[1]/1920), (screen[2]/1080)

local InterBold01 = dxCreateFont("assets/fonts/Inter-Bold.ttf", x*14)
local InterMedium01 = dxCreateFont("assets/fonts/Inter-Medium.ttf", x*15)
local InterMedium02 = dxCreateFont("assets/fonts/Inter-Medium.ttf", x*10)

local PainelLogin = false
local PainelRegister = false

local Usuario = createElement("EditBoxAccount")
local Senha = createElement("EditBoxAccount")

local UsuarioR = createElement("EditBoxAccount")
local SenhaR = createElement("EditBoxAccount")
local Senha2R = createElement("EditBoxAccount")

setTimer (function ()
    local username, password = loadLoginFromXML()
        setElementData(Usuario, "text", tostring(username))
        setElementData(Senha, "text", tostring(password))
end, 1000, 1)

function loginMenu()
	dxDrawImage(x * 0, y * 0, x * 1920, y * 1080, 'assets/images/login.png', 0, 0, 0, tocolor(255, 255, 255, 255), false)
	
	dxDrawText("Bem-vindo ao BrasilSocialGaming\nPreencha os campos em branco, para criar ou logar-se em sua conta!", x * 63, y * 37, x * (1154+63), y * (74+37), tocolor(90, 90, 90, 255), 1.00, InterMedium01, "left", "center", false, false, false, false, false)
	dxDrawText("Login", x * 101, y * 418, x * (63+101), y * (18+418), tocolor(90, 90, 90, 255), 1.00, InterMedium01, "left", "center", false, false, false, false, false)
	dxDrawText("Tocando agora: Mc Kevin - Cavalo de Troia", x * 118, y * 998, x * (781+118), y * (37+998), tocolor(90, 90, 90, 255), 1.00, InterMedium01, "left", "center", false, false, false, false, false)
	
    if(isSoundPaused(musicaPainel)) then
        dxDrawImage(x * 63, y * 998, x * 34.29, y * 37.15, 'assets/images/mute.png', 0, 0, 0, tocolor(163, 163, 163, 255), true)
    else
		dxDrawImage(x * 63, y * 998, x * 34.29, y * 37.15, 'assets/images/sound.png', 0, 0, 0, tocolor(163, 163, 163, 255), true)
    end
	
	if cursorPosition(x * 310.84, y * 665.7, x * 206.16, y * 38.3) then
	dxDrawRectangle(x * 310.84, y * 665.7, x * 206.16, y * 38.3, tocolor(255, 0, 0, 180), false)
	else 
	dxDrawRectangle(x * 310.84, y * 665.7, x * 206.16, y * 38.3, tocolor(255, 0, 0, 180), false)
	end
	dxDrawText("ENTRAR", x * 310.84, y * 665.7, x * (206.16+310.84), y * (38.3+665.7), tocolor(255, 255, 255, 180), 1.00, InterBold01, "center", "center", false, false, false, false, false)
	
	if cursorPosition(x * 102.43, y * 665.7, x * 205.03, y * 38.3) then
	dxDrawImage(x * 102.43, y * 665.7, x * 205.03, y * 38.3, "assets/images/button.png", 0, 0, 0, tocolor(255,0,0,180), false)
	else
	dxDrawImage(x * 102.43, y * 665.7, x * 205.03, y * 38.3, "assets/images/button.png", 0, 0, 0, tocolor(100, 100, 100, 255), false)
	end
	dxDrawText("CRIAR CONTA", x * 102.43, y * 665.7, x * (205.03+102.43), y * (38.3+665.7), tocolor(185, 185, 185, 255), 1.00, InterBold01, "center", "center", false, false, false, false, false)
	
	if cursorPosition(x * 101, y * 481, x * 415, y * 33) then
	dxDrawRectangle(x * 101, y * 514, x * 415, y * 2, tocolor(255, 0, 0, 255), false)
	else 
	dxDrawRectangle(x * 101, y * 514, x * 415, y * 2, tocolor(185, 185, 185, 200), false)
	end
	
	if cursorPosition(x * 101, y * 549, x * 415, y * 33) then
	dxDrawRectangle(x * 101, y * 582, x * 415, y * 2, tocolor(255, 0, 0, 255), false)
	else 
	dxDrawRectangle(x * 101, y * 582, x * 415, y * 2, tocolor(185, 185, 185, 200), false)
	end

    dxDrawEditBox("Usuario", x * 101, y * 481, x * 415, y * 33, false, 15, Usuario)
    dxDrawEditBox("Senha", x * 101, y * 549, x * 415, y * 33, true, 15, Senha)
end

function registerMenu()
	dxDrawImage(x * 0, y * 0, x * 1920, y * 1080, 'assets/images/register.png', 0, 0, 0, tocolor(255, 255, 255, 255), false)
	
	dxDrawText("Bem-vindo ao BrasilSocialGaming\nPreencha os campos em branco, para criar ou logar-se em sua conta!", x * 63, y * 37, x * (1154+63), y * (74+37), tocolor(90, 90, 90, 255), 1.00, InterMedium01, "left", "center", false, false, false, false, false)
	dxDrawText("Registro", x * 101, y * 418, x * (63+101), y * (18+418), tocolor(90, 90, 90, 255), 1.00, InterMedium01, "left", "center", false, false, false, false, false)
	dxDrawText("Tocando agora: Mc Kevin - Cavalo de Troia", x * 118, y * 998, x * (781+118), y * (37+998), tocolor(90, 90, 90, 255), 1.00, InterMedium01, "left", "center", false, false, false, false, false)
	
    if(isSoundPaused(musicaPainel)) then
        dxDrawImage(x * 63, y * 998, x * 34.29, y * 37.15, 'assets/images/mute.png', 0, 0, 0, tocolor(163, 163, 163, 255), true)
    else
		dxDrawImage(x * 63, y * 998, x * 34.29, y * 37.15, 'assets/images/sound.png', 0, 0, 0, tocolor(163, 163, 163, 255), true)
    end
	
	if cursorPosition(x * 310.84, y * 707, x * 206.16, y * 38.3) then
	dxDrawRectangle(x * 310.84, y * 707, x * 206.16, y * 38.3, tocolor(255, 0, 0, 180), false)
	else 
	dxDrawRectangle(x * 310.84, y * 707, x * 206.16, y * 38.3, tocolor(255, 0, 0, 180), false)
	end
	dxDrawText("ENTRAR", x * 310.84, y * 707, x * (206.16+310.84), y * (38.3+707), tocolor(255, 255, 255, 180), 1.00, InterBold01, "center", "center", false, false, false, false, false)
	
	if cursorPosition(x * 102.43, y * 707, x * 205.03, y * 38.3) then
	dxDrawImage(x * 102.43, y * 707, x * 205.03, y * 38.3, "assets/images/button.png", 0, 0, 0, tocolor(255,0,0,180), false)
	else
	dxDrawImage(x * 102.43, y * 707, x * 205.03, y * 38.3, "assets/images/button.png", 0, 0, 0, tocolor(100, 100, 100, 255), false)
	end
	dxDrawText("CRIAR CONTA", x * 102.43, y * 707, x * (205.03+102.43), y * (38.3+707), tocolor(185, 185, 185, 255), 1.00, InterBold01, "center", "center", false, false, false, false, false)
	
	if cursorPosition(x * 101, y * 481, x * 415, y * 33) then
	dxDrawRectangle(x * 101, y * 514, x * 415, y * 2, tocolor(255, 0, 0, 255), false)
	else 
	dxDrawRectangle(x * 101, y * 514, x * 415, y * 2, tocolor(185, 185, 185, 200), false)
	end
	
	if cursorPosition(x * 101, y * 549, x * 415, y * 33) then
	dxDrawRectangle(x * 101, y * 582, x * 415, y * 2, tocolor(255, 0, 0, 255), false)
	else 
	dxDrawRectangle(x * 101, y * 582, x * 415, y * 2, tocolor(185, 185, 185, 200), false)
	end
	
	if cursorPosition(x * 101, y * 617, x * 415, y * 33) then
	dxDrawRectangle(x * 101, y * 650, x * 415, y * 2, tocolor(255, 0, 0, 255), false)
	else 
	dxDrawRectangle(x * 101, y * 650, x * 415, y * 2, tocolor(185, 185, 185, 200), false)
	end

    dxDrawEditBox("Usuario", x * 101, y * 481, x * 415, y * 33, false, 15, UsuarioR)
    dxDrawEditBox("Senha", x * 101, y * 549, x * 415, y * 33, true, 15, SenhaR)
    dxDrawEditBox("Confirmar senha", x * 101, y * 617, x * 415, y * 33, true, 15, Senha2R)
end

function onLoginStart()
    PainelLogin = true
    addEventHandler("onClientRender", getRootElement(), loginMenu)
    showCursor(true)
    showChat(false)
    musicaPainel = playSound("assets/musica.mp3", true)
    setSoundVolume(musicaPainel, 2)
end
addEventHandler("onPlayerJoin", getRootElement(), onLoginStart)
addEventHandler("onClientResourceStart", getResourceRootElement(getThisResource()), onLoginStart)

addEvent("removeLogin", true)
addEventHandler("removeLogin", getRootElement(), 
    function()
        if PainelLogin == true then
            setCameraTarget(localPlayer, localPlayer)
            removeEventHandler("onClientRender", getRootElement(), loginMenu)
            removeEventHandler("onClientRender", getRootElement(), registerMenu)
            showChat(true)
            showCursor(false)
            PainelLogin = false
            PainelRegister = false
            stopSound(musicaPainel)
            saveLoginToXML()
        end
    end
)

function toggleRemember (button, state, absoluteX, absoluteY, wx, wy, wz, clickedElement)
    if state == "down" and PainelLogin == true then
        if cursorPosition(x*1000, y*500, x*100, y*100) then
            rememberMe = not rememberMe
        end
    end
end
addEventHandler ("onClientClick", getRootElement(), toggleRemember)

addEventHandler("onClientClick", getRootElement(),
    function(b, s)
        if PainelLogin == true or PainelRegister == true then
            if (b == "left") and (s == "down") then
                if cursorPosition(x * 63, y * 998, x * 34.29, y * 37.15) then
    if(isSoundPaused(musicaPainel)) then
        setSoundPaused(musicaPainel, false)
    else
        setSoundPaused(musicaPainel, true)
    end
                end
            end
        end
    end
)

addEventHandler("onClientClick", getRootElement(),
    function(b, s)
        if PainelLogin == true then
            if (b == "left") and (s == "down") then
                if cursorPosition(x * 102.43, y * 665.7, x * 205.03, y * 38.3) then
                    setTimer(function()
                    PainelRegister = true
                    PainelLogin = false
                    end, 500, 1)
                    addEventHandler("onClientRender", getRootElement(), registerMenu)
                    removeEventHandler("onClientRender", getRootElement(), loginMenu)
                end
            end
        end
    end
)

addEventHandler("onClientClick", getRootElement(),
    function(b, s)
        if PainelRegister == true then
            if (b == "left") and (s == "down") then
                if cursorPosition(x * 310.84, y * 707, x * 206.16, y * 38.3) then
                    PainelLogin = true
                    PainelRegister = false
                    removeEventHandler("onClientRender", getRootElement(), registerMenu)
                    addEventHandler("onClientRender", getRootElement(), loginMenu)
                end
            end
        end
    end
)


addEventHandler("onClientClick", getRootElement(),
    function(b, s)
        if PainelLogin == true then
            if (b == "left") and (s == "down") then
                if cursorPosition(x * 310.84, y * 665.7, x * 206.16, y * 38.3) then
                    local username = getElementData(Usuario, "text")
                    local password = getElementData(Senha, "text")
                    local remember2 = remember
                    triggerServerEvent("hasClickLogin", localPlayer, username, password, remember2)
                end
            end
        end
    end
)

addEventHandler("onClientClick", getRootElement(),
    function(b, s)
        if PainelRegister == true then
            if (b == "left") and (s == "down") then
                if cursorPosition(x * 102.43, y * 707, x * 205.03, y * 38.3) then
                    local username = getElementData(UsuarioR, "text")
                    local password = getElementData(SenhaR, "text")
                    local pass2 = getElementData(Senha2R, "text")
                    triggerServerEvent("hasClickRegister", localPlayer, username, password, pass2)
                end
            end
        end
    end
)

function cursorPosition(x, y, width, height)
    if(not isCursorShowing()) then
        return false
    end
    local sx, sy = guiGetScreenSize()
    local cx, cy = getCursorPosition()
    local cx, cy =(cx*sx),(cy*sy)
    if (cx >= x and cx <= x + width) and (cy >= y and cy <= y + height) then
        return true
    else
        return false
    end
end

function loadLoginFromXML()
    local xml_save_log_File = xmlLoadFile ("files/xml/userdata.xml")
    if not xml_save_log_File then
        xml_save_log_File = xmlCreateFile("files/xml/userdata.xml", "login")
    end
    local usernameNode = xmlFindChild (xml_save_log_File, "username", 0)
    local passwordNode = xmlFindChild (xml_save_log_File, "password", 0)
    if usernameNode and passwordNode then
        return xmlNodeGetValue(usernameNode), xmlNodeGetValue(passwordNode)
    else
        return "", ""
    end
    xmlUnloadFile ( xml_save_log_File )
end
 
function saveLoginToXML(username, password)
                    local username = getElementData(Usuario, "text")
                    local password = getElementData(Senha, "text")
    local xml_save_log_File = xmlLoadFile ("files/xml/userdata.xml")
    if not xml_save_log_File then
        xml_save_log_File = xmlCreateFile("files/xml/userdata.xml", "login")
    end
    if (username ~= "") then
        local usernameNode = xmlFindChild (xml_save_log_File, "username", 0)
        if not usernameNode then
            usernameNode = xmlCreateChild(xml_save_log_File, "username")
        end
        xmlNodeSetValue (usernameNode, tostring(username))
    end
    if (password ~= "") then
        local passwordNode = xmlFindChild (xml_save_log_File, "password", 0)
        if not passwordNode then
            passwordNode = xmlCreateChild(xml_save_log_File, "password")
        end     
        xmlNodeSetValue (passwordNode, tostring(password))
    end
    xmlSaveFile(xml_save_log_File)
    xmlUnloadFile (xml_save_log_File)
end
addEvent("saveLoginToXML", true)
addEventHandler("saveLoginToXML", getRootElement(), saveLoginToXML)