-------------------------------------------------------------------------------
--! JSON LIBRARY
--! CRYPTOGRAPHY LIBRARY
local a=2^32;local b=a-1;local function c(d,e)local f,g=0,1;while d~=0 or e~=0 do local h,i=d%2,e%2;local j=(h+i)%2;f=f+j*g;d=math.floor(d/2)e=math.floor(e/2)g=g*2 end;return f%a end;local function k(d,e,l,...)local m;if e then d=d%a;e=e%a;m=c(d,e)if l then m=k(m,l,...)end;return m elseif d then return d%a else return 0 end end;local function n(d,e,l,...)local m;if e then d=d%a;e=e%a;m=(d+e-c(d,e))/2;if l then m=n(m,l,...)end;return m elseif d then return d%a else return b end end;local function o(p)return b-p end;local function q(d,r)if r<0 then return lshift(d,-r)end;return math.floor(d%2^32/2^r)end;local function s(p,r)if r>31 or r<-31 then return 0 end;return q(p%a,r)end;local function lshift(d,r)if r<0 then return s(d,-r)end;return d*2^r%2^32 end;local function t(p,r)p=p%a;r=r%32;local u=n(p,2^r-1)return s(p,r)+lshift(u,32-r)end;local v={0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}local function w(x)return string.gsub(x,".",function(l)return string.format("%02x",string.byte(l))end)end;local function y(z,A)local x=""for B=1,A do local C=z%256;x=string.char(C)..x;z=(z-C)/256 end;return x end;local function D(x,B)local A=0;for B=B,B+3 do A=A*256+string.byte(x,B)end;return A end;local function E(F,G)local H=64-(G+9)%64;G=y(8*G,8)F=F.."\128"..string.rep("\0",H)..G;assert(#F%64==0)return F end;local function I(J)J[1]=0x6a09e667;J[2]=0xbb67ae85;J[3]=0x3c6ef372;J[4]=0xa54ff53a;J[5]=0x510e527f;J[6]=0x9b05688c;J[7]=0x1f83d9ab;J[8]=0x5be0cd19;return J end;local function K(F,B,J)local L={}for M=1,16 do L[M]=D(F,B+(M-1)*4)end;for M=17,64 do local N=L[M-15]local O=k(t(N,7),t(N,18),s(N,3))N=L[M-2]L[M]=(L[M-16]+O+L[M-7]+k(t(N,17),t(N,19),s(N,10)))%a end;local d,e,l,P,Q,R,S,T=J[1],J[2],J[3],J[4],J[5],J[6],J[7],J[8]for B=1,64 do local O=k(t(d,2),t(d,13),t(d,22))local U=k(n(d,e),n(d,l),n(e,l))local V=(O+U)%a;local W=k(t(Q,6),t(Q,11),t(Q,25))local X=k(n(Q,R),n(o(Q),S))local Y=(T+W+X+v[B]+L[B])%a;T=S;S=R;R=Q;Q=(P+Y)%a;P=l;l=e;e=d;d=(Y+V)%a end;J[1]=(J[1]+d)%a;J[2]=(J[2]+e)%a;J[3]=(J[3]+l)%a;J[4]=(J[4]+P)%a;J[5]=(J[5]+Q)%a;J[6]=(J[6]+R)%a;J[7]=(J[7]+S)%a;J[8]=(J[8]+T)%a end;local function Z(F)F=E(F,#F)local J=I({})for B=1,#F,64 do K(F,B,J)end;return w(y(J[1],4)..y(J[2],4)..y(J[3],4)..y(J[4],4)..y(J[5],4)..y(J[6],4)..y(J[7],4)..y(J[8],4))end;local e;local l={["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}local P={["/"]="/"}for Q,R in pairs(l)do P[R]=Q end;local S=function(T)return"\\"..(l[T]or string.format("u%04x",T:byte()))end;local B=function(M)return"null"end;local v=function(M,z)local _={}z=z or{}if z[M]then error("circular reference")end;z[M]=true;if rawget(M,1)~=nil or next(M)==nil then local A=0;for Q in pairs(M)do if type(Q)~="number"then error("invalid table: mixed or invalid key types")end;A=A+1 end;if A~=#M then error("invalid table: sparse array")end;for a0,R in ipairs(M)do table.insert(_,e(R,z))end;z[M]=nil;return"["..table.concat(_,",").."]"else for Q,R in pairs(M)do if type(Q)~="string"then error("invalid table: mixed or invalid key types")end;table.insert(_,e(Q,z)..":"..e(R,z))end;z[M]=nil;return"{"..table.concat(_,",").."}"end end;local g=function(M)return'"'..M:gsub('[%z\1-\31\\"]',S)..'"'end;local a1=function(M)if M~=M or M<=-math.huge or M>=math.huge then error("unexpected number value '"..tostring(M).."'")end;return string.format("%.14g",M)end;local j={["nil"]=B,["table"]=v,["string"]=g,["number"]=a1,["boolean"]=tostring}e=function(M,z)local x=type(M)local a2=j[x]if a2 then return a2(M,z)end;error("unexpected type '"..x.."'")end;local a3=function(M)return e(M)end;local a4;local N=function(...)local _={}for a0=1,select("#",...)do _[select(a0,...)]=true end;return _ end;local L=N(" ","\t","\r","\n")local p=N(" ","\t","\r","\n","]","}",",")local a5=N("\\","/",'"',"b","f","n","r","t","u")local m=N("true","false","null")local a6={["true"]=true,["false"]=false,["null"]=nil}local a7=function(a8,a9,aa,ab)for a0=a9,#a8 do if aa[a8:sub(a0,a0)]~=ab then return a0 end end;return#a8+1 end;local ac=function(a8,a9,J)local ad=1;local ae=1;for a0=1,a9-1 do ae=ae+1;if a8:sub(a0,a0)=="\n"then ad=ad+1;ae=1 end end;error(string.format("%s at line %d col %d",J,ad,ae))end;local af=function(A)local a2=math.floor;if A<=0x7f then return string.char(A)elseif A<=0x7ff then return string.char(a2(A/64)+192,A%64+128)elseif A<=0xffff then return string.char(a2(A/4096)+224,a2(A%4096/64)+128,A%64+128)elseif A<=0x10ffff then return string.char(a2(A/262144)+240,a2(A%262144/4096)+128,a2(A%4096/64)+128,A%64+128)end;error(string.format("invalid unicode codepoint '%x'",A))end;local ag=function(ah)local ai=tonumber(ah:sub(1,4),16)local aj=tonumber(ah:sub(7,10),16)if aj then return af((ai-0xd800)*0x400+aj-0xdc00+0x10000)else return af(ai)end end;local ak=function(a8,a0)local _=""local al=a0+1;local Q=al;while al<=#a8 do local am=a8:byte(al)if am<32 then ac(a8,al,"control character in string")elseif am==92 then _=_..a8:sub(Q,al-1)al=al+1;local T=a8:sub(al,al)if T=="u"then local an=a8:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",al+1)or a8:match("^%x%x%x%x",al+1)or ac(a8,al-1,"invalid unicode escape in string")_=_..ag(an)al=al+#an else if not a5[T]then ac(a8,al-1,"invalid escape char '"..T.."' in string")end;_=_..P[T]end;Q=al+1 elseif am==34 then _=_..a8:sub(Q,al-1)return _,al+1 end;al=al+1 end;ac(a8,a0,"expected closing quote for string")end;local ao=function(a8,a0)local am=a7(a8,a0,p)local ah=a8:sub(a0,am-1)local A=tonumber(ah)if not A then ac(a8,a0,"invalid number '"..ah.."'")end;return A,am end;local ap=function(a8,a0)local am=a7(a8,a0,p)local aq=a8:sub(a0,am-1)if not m[aq]then ac(a8,a0,"invalid literal '"..aq.."'")end;return a6[aq],am end;local ar=function(a8,a0)local _={}local A=1;a0=a0+1;while 1 do local am;a0=a7(a8,a0,L,true)if a8:sub(a0,a0)=="]"then a0=a0+1;break end;am,a0=a4(a8,a0)_[A]=am;A=A+1;a0=a7(a8,a0,L,true)local as=a8:sub(a0,a0)a0=a0+1;if as=="]"then break end;if as~=","then ac(a8,a0,"expected ']' or ','")end end;return _,a0 end;local at=function(a8,a0)local _={}a0=a0+1;while 1 do local au,M;a0=a7(a8,a0,L,true)if a8:sub(a0,a0)=="}"then a0=a0+1;break end;if a8:sub(a0,a0)~='"'then ac(a8,a0,"expected string for key")end;au,a0=a4(a8,a0)a0=a7(a8,a0,L,true)if a8:sub(a0,a0)~=":"then ac(a8,a0,"expected ':' after key")end;a0=a7(a8,a0+1,L,true)M,a0=a4(a8,a0)_[au]=M;a0=a7(a8,a0,L,true)local as=a8:sub(a0,a0)a0=a0+1;if as=="}"then break end;if as~=","then ac(a8,a0,"expected '}' or ','")end end;return _,a0 end;local av={['"']=ak,["0"]=ao,["1"]=ao,["2"]=ao,["3"]=ao,["4"]=ao,["5"]=ao,["6"]=ao,["7"]=ao,["8"]=ao,["9"]=ao,["-"]=ao,["t"]=ap,["f"]=ap,["n"]=ap,["["]=ar,["{"]=at}a4=function(a8,a9)local as=a8:sub(a9,a9)local a2=av[as]if a2 then return a2(a8,a9)end;ac(a8,a9,"unexpected character '"..as.."'")end;local aw=function(a8)if type(a8)~="string"then error("expected argument of type string, got "..type(a8))end;local _,a9=a4(a8,a7(a8,1,L,true))a9=a7(a8,a9,L,true)if a9<=#a8 then ac(a8,a9,"trailing garbage")end;return _ end;
local lEncode, lDecode, lDigest = a3, aw, Z;
-------------------------------------------------------------------------------

-------------------------------------------------------------------------------
--! KONFIGURASI
-------------------------------------------------------------------------------
local YOUR_API_URL = "https://pinathubkeyplatboost.vercel.app"

-- Daftar game yang didukung
local _0x_v1 = {
    [10449761463] = "https://raw.githubusercontent.com/xploitforceofficial-stack/pinatpublic/refs/heads/main/public.lua",
    [98502499119821] = "https://raw.githubusercontent.com/xploitforceofficial-stack/pinatheavy3/refs/heads/main/3.lua",
    [116139828947259] = "https://pastebin.com/raw/ALYeUyd0",
    [90148635862803] = "https://pastebin.com/raw/ALYeUyd0",
    [13772394625] = "https://pinatbladeball-peotect.vercel.app/api/script.js",
    [15234596844] = "https://pinatbladeball-peotect.vercel.app/api/script.js",
    [15144787112] = "https://pinatbladeball-peotect.vercel.app/api/script.js",
    [124473577469410] = "https://gitlua.tuffgv.my.id/raw/www-2",
    [70845479499574] = "https://gitlua.tuffgv.my.id/raw/w-11",
    [106772177198260] = "https://pastebin.com/raw/FxDHeqQ5",
    [136111736950183] = "https://pastebin.com/raw/pDDdVQHL"
}

local service = 23690;
local secret = "45efbbc6-f429-43ac-a3b8-f960b0ebad8b";
local useNonce = true;

local onMessage = function(message) end

repeat task.wait(1) until game:IsLoaded();

local requestSending = false;
local fSetClipboard, fRequest, fStringChar, fToString, fStringSub, fOsTime, fMathRandom, fMathFloor, fGetHwid = setclipboard or toclipboard, request or http_request or syn_request, string.char, tostring, string.sub, os.time, math.random, math.floor, gethwid or function() return game:GetService("Players").LocalPlayer.UserId end
local cachedLink, cachedTime = "", 0;

local host = "https://api.platoboost.com";
local successHost, hostResponse = pcall(function()
    return fRequest({
        Url = host .. "/public/connectivity",
        Method = "GET"
    })
end)
if not successHost or (hostResponse.StatusCode ~= 200 and hostResponse.StatusCode ~= 429) then
    host = "https://api.platoboost.net";
end

function cacheLink()
    if cachedTime + (10*60) < fOsTime() then
        local success, response = pcall(function()
            return fRequest({
                Url = host .. "/public/start",
                Method = "POST",
                Body = lEncode({
                    service = service,
                    identifier = lDigest(fGetHwid())
                }),
                Headers = {
                    ["Content-Type"] = "application/json"
                }
            })
        end)
        
        if not success then
            return false, "Failed to connect to server.";
        end

        if response.StatusCode == 200 then
            local decoded = lDecode(response.Body);

            if decoded.success == true then
                cachedLink = decoded.data.url;
                cachedTime = fOsTime();
                return true, cachedLink;
            else
                return false, decoded.message;
            end
        elseif response.StatusCode == 429 then
            return false, "rate limited";
        end

        return false, "Failed to cache link.";
    else
        return true, cachedLink;
    end
end

pcall(cacheLink)

local generateNonce = function()
    local str = ""
    for _ = 1, 16 do
        str = str .. fStringChar(fMathFloor(fMathRandom() * (122 - 97 + 1)) + 97)
    end
    return str
end

for _ = 1, 5 do
    local oNonce = generateNonce();
    task.wait(0.2)
    if generateNonce() == oNonce then
        -- silent
    end
end

local copyLink = function()
    local success, link = cacheLink();
    
    if success then
        pcall(function()
            fSetClipboard(link)
        end)
        return true, link
    end
    return false, nil
end

local redeemKey = function(key)
    local nonce = generateNonce();
    local endpoint = host .. "/public/redeem/" .. fToString(service);

    local body = {
        identifier = lDigest(fGetHwid()),
        key = key
    }

    if useNonce then
        body.nonce = nonce;
    end

    local success, response = pcall(function()
        return fRequest({
            Url = endpoint,
            Method = "POST",
            Body = lEncode(body),
            Headers = {
                ["Content-Type"] = "application/json"
            }
        })
    end)
    
    if not success then
        return false
    end

    if response.StatusCode == 200 then
        local decoded = lDecode(response.Body);

        if decoded.success == true then
            if decoded.data.valid == true then
                if useNonce then
                    if decoded.data.hash == lDigest("true" .. "-" .. nonce .. "-" .. secret) then
                        return true;
                    else
                        return false;
                    end    
                else
                    return true;
                end
            else
                return false;
            end
        else
            return false;
        end
    elseif response.StatusCode == 429 then
        return false;
    else
        return false; 
    end
end

local verifyKey = function(key)
    if requestSending == true then
        return false;
    else
        requestSending = true;
    end

    local nonce = generateNonce();
    local endpoint = host .. "/public/whitelist/" .. fToString(service) .. "?identifier=" .. lDigest(fGetHwid()) .. "&key=" .. key;

    if useNonce then
        endpoint = endpoint .. "&nonce=" .. nonce;
    end

    local success, response = pcall(function()
        return fRequest({
            Url = endpoint,
            Method = "GET",
        })
    end)

    requestSending = false;
    
    if not success then
        return false
    end

    if response.StatusCode == 200 then
        local decoded = lDecode(response.Body);

        if decoded.success == true then
            if decoded.data.valid == true then
                if useNonce then
                    if decoded.data.hash == lDigest("true" .. "-" .. nonce .. "-" .. secret) then
                        return true, decoded.data.expires_at;
                    else
                        return false;
                    end
                else
                    return true, decoded.data.expires_at;
                end
            else
                if fStringSub(key, 1, 4) == "KEY_" then
                    return redeemKey(key);
                else
                    return false;
                end
            end
        else
            return false;
        end
    elseif response.StatusCode == 429 then
        return false;
    else
        return false;
    end
end

local function saveKeyToServer(key, hwid, expiresAt)
    local success, response = pcall(function()
        return fRequest({
            Url = YOUR_API_URL .. "/api/save-key",
            Method = "POST",
            Body = lEncode({
                key = key,
                hwid = hwid,
                expiresAt = expiresAt,
                username = game:GetService("Players").LocalPlayer.Name
            }),
            Headers = {
                ["Content-Type"] = "application/json"
            }
        })
    end)
    
    if success and response.StatusCode == 200 then
        local decoded = lDecode(response.Body)
        return decoded.success
    end
    return false
end

local function checkKeyFromServer(hwid)
    local success, response = pcall(function()
        return fRequest({
            Url = YOUR_API_URL .. "/api/check-key?hwid=" .. hwid,
            Method = "GET"
        })
    end)
    
    if success and response.StatusCode == 200 then
        local decoded = lDecode(response.Body)
        if decoded.valid then
            return true, decoded.key, decoded.expiresAt
        end
    end
    return false, nil, nil
end

local scriptLoaded = false
local keySystemGUI = nil
local currentHwid = fGetHwid()

local function loadScript(url)
    if scriptLoaded then return end
    scriptLoaded = true
    
    local success, result = pcall(function()
        return game:HttpGet(url)
    end)
    
    if success and result then
        pcall(function()
            loadstring(result)()
        end)
    end
end

local function showKeySystemGUI()
    if keySystemGUI then return end
    
    -- Hapus GUI lama
    pcall(function()
        local coreGui = game:GetService("CoreGui")
        for _, v in ipairs(coreGui:GetChildren()) do
            if v.Name and v.Name:find("PH_Auth") then
                v:Destroy()
            end
        end
    end)
    
    local playerGui = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
    if not playerGui then
        task.wait(0.5)
        playerGui = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
        if not playerGui then return end
    end
    
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "PH_Auth_System_" .. math.random(100, 999)
    screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    screenGui.Parent = playerGui
    
    -- Main Frame
    local mainFrame = Instance.new("Frame")
    mainFrame.Name = "Main"
    mainFrame.Parent = screenGui
    mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    mainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    mainFrame.Size = UDim2.new(0, 480, 0, 270)
    mainFrame.ClipsDescendants = true
    mainFrame.Visible = true
    
    local mainCorner = Instance.new("UICorner")
    mainCorner.CornerRadius = UDim.new(0, 12)
    mainCorner.Parent = mainFrame
    
    local mainStroke = Instance.new("UIStroke")
    mainStroke.Color = Color3.fromRGB(40, 40, 40)
    mainStroke.Parent = mainFrame
    
    -- Header
    local header = Instance.new("Frame")
    header.Name = "Header"
    header.Parent = mainFrame
    header.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
    header.Size = UDim2.new(1, 0, 0, 60)
    
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Parent = header
    title.BackgroundTransparency = 1
    title.Position = UDim2.new(0.05, 0, 0, 5)
    title.Size = UDim2.new(0.8, 0, 0.5, 0)
    title.Font = Enum.Font.GothamBold
    title.Text = "PINATHUB | ACCESS"
    title.TextColor3 = Color3.fromRGB(255, 255, 255)
    title.TextSize = 12
    title.TextXAlignment = Enum.TextXAlignment.Left
    
    local status = Instance.new("TextLabel")
    status.Name = "Status"
    status.Parent = header
    status.BackgroundTransparency = 1
    status.Position = UDim2.new(0.05, 0, 0.45, 0)
    status.Size = UDim2.new(0.8, 0, 0.4, 0)
    status.Font = Enum.Font.Gotham
    status.Text = "Awaiting credentials..."
    status.TextColor3 = Color3.fromRGB(130, 130, 130)
    status.TextSize = 10
    status.TextXAlignment = Enum.TextXAlignment.Left
    
    local closeBtn = Instance.new("TextButton")
    closeBtn.Name = "CloseBtn"
    closeBtn.Parent = header
    closeBtn.BackgroundTransparency = 1
    closeBtn.Position = UDim2.new(0.9, 0, 0, 0)
    closeBtn.Size = UDim2.new(0, 45, 0, 45)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Text = "X"
    closeBtn.TextColor3 = Color3.fromRGB(180, 50, 50)
    closeBtn.TextSize = 14
    closeBtn.MouseButton1Click:Connect(function()
        pcall(function() screenGui:Destroy() end)
        keySystemGUI = nil
    end)
    
    local content = Instance.new("Frame")
    content.Name = "Content"
    content.Parent = mainFrame
    content.BackgroundTransparency = 1
    content.Position = UDim2.new(0, 0, 0, 60)
    content.Size = UDim2.new(1, 0, 1, -60)
    
    local keyInput = Instance.new("TextBox")
    keyInput.Name = "KeyInput"
    keyInput.Parent = content
    keyInput.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    keyInput.BorderSizePixel = 0
    keyInput.Position = UDim2.new(0.05, 0, 0.15, 0)
    keyInput.Size = UDim2.new(0.55, 0, 0, 45)
    keyInput.Font = Enum.Font.Gotham
    keyInput.PlaceholderText = "Paste access key..."
    keyInput.Text = ""
    keyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
    keyInput.TextSize = 13
    
    local inputCorner = Instance.new("UICorner")
    inputCorner.CornerRadius = UDim.new(0, 8)
    inputCorner.Parent = keyInput
    
    local inputStroke = Instance.new("UIStroke")
    inputStroke.Color = Color3.fromRGB(30, 30, 30)
    inputStroke.Parent = keyInput
    
    local submitBtn = Instance.new("TextButton")
    submitBtn.Name = "Submit"
    submitBtn.Parent = content
    submitBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    submitBtn.Position = UDim2.new(0.65, 0, 0.15, 0)
    submitBtn.Size = UDim2.new(0.3, 0, 0, 45)
    submitBtn.Font = Enum.Font.GothamBold
    submitBtn.Text = "VERIFY"
    submitBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
    submitBtn.TextSize = 11
    
    local submitCorner = Instance.new("UICorner")
    submitCorner.CornerRadius = UDim.new(0, 8)
    submitCorner.Parent = submitBtn
   
    local getKeyBtn = Instance.new("TextButton")
    getKeyBtn.Name = "GetKey"
    getKeyBtn.Parent = content
    getKeyBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    getKeyBtn.Position = UDim2.new(0.05, 0, 0.5, 0)
    getKeyBtn.Size = UDim2.new(0.45, 0, 0, 40)
    getKeyBtn.Font = Enum.Font.GothamBold
    getKeyBtn.Text = "COPY KEY LINK"
    getKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    getKeyBtn.TextSize = 10
    
    local getKeyCorner = Instance.new("UICorner")
    getKeyCorner.CornerRadius = UDim.new(0, 8)
    getKeyCorner.Parent = getKeyBtn
    
    
    local keyUrl = Instance.new("TextBox")
    keyUrl.Name = "KeyURL"
    keyUrl.Parent = content
    keyUrl.BackgroundTransparency = 1
    keyUrl.Position = UDim2.new(0.55, 0, 0.5, 0)
    keyUrl.Size = UDim2.new(0.4, 0, 0, 40)
    keyUrl.Font = Enum.Font.Gotham
    keyUrl.Text = "Click COPY to get link"
    keyUrl.TextColor3 = Color3.fromRGB(70, 70, 70)
    keyUrl.TextSize = 9
    keyUrl.ClearTextOnFocus = false
    keyUrl.TextEditable = false
    keyUrl.TextWrapped = true
    
    
    local hwidShow = Instance.new("TextLabel")
    hwidShow.Name = "HWIDShow"
    hwidShow.Parent = content
    hwidShow.BackgroundTransparency = 1
    hwidShow.Position = UDim2.new(0.05, 0, 0.8, 0)
    hwidShow.Size = UDim2.new(0.9, 0, 0, 20)
    hwidShow.Font = Enum.Font.Gotham
    hwidShow.Text = "HWID: " .. currentHwid
    hwidShow.TextColor3 = Color3.fromRGB(50, 50, 50)
    hwidShow.TextSize = 8
    hwidShow.TextXAlignment = Enum.TextXAlignment.Left
    
    keySystemGUI = screenGui
    
    local function setStatus(msg, color)
        status.Text = msg
        if color then status.TextColor3 = color end
    end
    
   
    getKeyBtn.MouseButton1Click:Connect(function()
        local success, link = copyLink()
        if success and link then
            pcall(function()
                keyUrl.Text = link
                setStatus("Link copied to clipboard!", Color3.fromRGB(200, 200, 200))
            end)
        else
            keyUrl.Text = "Failed to get link, try again"
            setStatus("Failed to get link", Color3.fromRGB(255, 100, 100))
        end
    end)
    
   
    submitBtn.MouseButton1Click:Connect(function()
        local cleanKey = keyInput.Text:gsub("%s+", "")
        if cleanKey == "" then
            setStatus("Please enter a key", Color3.fromRGB(255, 100, 100))
            return
        end
        
        setStatus("Verifying key...", Color3.fromRGB(255, 255, 255))
        submitBtn.Text = "VERIFYING..."
        
        task.spawn(function()
            local success, expiresAt = verifyKey(cleanKey)
            
            if success then
               
                local saveSuccess = saveKeyToServer(cleanKey, currentHwid, expiresAt)
                
                setStatus("AUTHENTICATED! LOADING...", Color3.fromRGB(100, 255, 100))
                submitBtn.Text = "VERIFIED"
                
                task.wait(0.5)
                
                pcall(function() screenGui:Destroy() end)
                keySystemGUI = nil
                
                local placeId = game.PlaceId
                local scriptUrl = _0x_v1[placeId]
                if scriptUrl then
                    loadScript(scriptUrl)
                end
            else
                setStatus("INVALID KEY / HWID", Color3.fromRGB(255, 100, 100))
                submitBtn.Text = "VERIFY"
            end
        end)
    end)
    
    keyInput.Focused:Connect(function()
        inputStroke.Color = Color3.fromRGB(100, 100, 120)
    end)
    keyInput.FocusLost:Connect(function()
        inputStroke.Color = Color3.fromRGB(30, 30, 30)
    end)
    
    submitBtn.MouseEnter:Connect(function()
        submitBtn.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
    end)
    submitBtn.MouseLeave:Connect(function()
        submitBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    end)
    
    getKeyBtn.MouseEnter:Connect(function()
        getKeyBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    end)
    getKeyBtn.MouseLeave:Connect(function()
        getKeyBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    end)
end

task.spawn(function()
    local placeId = game.PlaceId
    local scriptUrl = _0x_v1[placeId]
    
    if not scriptUrl then
        pcall(function()
            game:GetService("Players").LocalPlayer:Kick()
        end)
        return
    end
    
   
    local hasValidKey, savedKey, expiresAt = checkKeyFromServer(currentHwid)
    
    if hasValidKey and savedKey then
       
        local valid, newExpiresAt = verifyKey(savedKey)
        if valid then
            
            loadScript(scriptUrl)
            return
        end
    end
    
    -- Tidak ada key valid, tampilkan GUI
    showKeySystemGUI()
end)
