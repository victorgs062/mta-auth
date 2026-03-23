addEvent("hasClickLogin", true)
addEventHandler("hasClickLogin", getRootElement(), 
	function(username, password)
		if username == "" then
			showInfobox(source, "error", "Preencha seu nome de usuario!")
			return
		end

		if password == "" then
			showInfobox(source, "error", "Preencha sua senha!")
			return
		end

		local account = getAccount(username, password)

		if account == false then
			showInfobox(source, "error", "Esse nome de usuario ou senha não existe!")
			return
		end

		logIn(source, account, password)
		showInfobox(source, "info", "Você fez o login com sucesso!")
		triggerClientEvent(source, "removeLogin", root)
	end
)

addEvent("hasClickRegister", true)
addEventHandler("hasClickRegister", getRootElement(),
	function(username, password, pass2)
		if username == "" then
			showInfobox(source, "error", "Preencha seu nome de usuario!")
			return
		end

		if password == "" then
			showInfobox(source, "error", "Preencha sua senha!")
			return
		end
		
		if pass2 == "" then
			showInfobox(source, "error", "Confirme sua senha!")
			return
		end
		if pass2 == password then
		else
			showInfobox(source, "error", "As senhas não batem!")
			return
		end
		local account = getAccount(username, password)
		if account then
			showInfobox(source, "error", "Ja existe uma conta com o mesmo nome!")
			return
		end
		if (#getAccountsBySerial(getPlayerSerial(source)) > 5) then
			showInfobox(source, "error", "Você so pode criar maximo 5 contas!")
			return
		end
		local accountAdded = addAccount(tostring(username), tostring(password)) 
		if not accountAdded then
			showInfobox(source, "error", "Tente novamente com Novo Usuário e Senha!")
			return
		end
		logIn(source, accountAdded, password)
		showInfobox(source, "info", "Registrado com Sucesso", "Usuario: " .. username .. " | Senha: " .. password .. "")
		triggerClientEvent(source, "removeLogin", root)
	end
)

function showInfobox(element, type, msg, msg2, imgPath, color)
	if isElement(element) then
		exports["[HS]Infobox"]:addBox(element, type, msg) 
	end
end