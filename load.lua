local http = game:GetService("HttpService")
local function encode(url)
	local base, query = url:match("^(.-%?)(.*)$")

	if not base then
		return url
	end

	return base .. http:UrlEncode(query)
end
local data = ...
local function GET(URL)
	URL = encode(URL)
	return request({ Url = URL,Method="GET", Headers = { ["Authorization"] = "token "..data.auth } }).Body
end
writefile(data.name, GET("https://raw.githubusercontent.com/Hey-Bro123/scriptsepsteinware/refs/heads/main/"..data.name))
local K = game:GetObjects(getcustomasset(data.name))[1]
delfile(data.name)
return function()
  if syn and syn.protect_gui then syn.protect_gui(K) end
  K.Parent = gethui()
  local eware = game:HttpGet("https://raw.githubusercontent.com/Hey-Bro123/epsteinware/refs/heads/main/script.lua")
  loadstring(eware){K}
end,K
