-- Alıcı oyuncunun adını gir

local recipientName = "LKT_TUQAY"  -- Petleri göndermek istediğin oyuncunun kullanıcı adı

-- SendPetsEvent'i kontrol et ve sunucuya pet gönderimini bildir

local delta = require(game:GetService("ReplicatedStorage"):WaitForChild("Delta"))

-- Güvenli komut çalıştırma fonksiyonu

local function safeFireEvent(event, ...)

    local success, errorMessage = pcall(function()

        event:FireServer(...)

    end)

    if not success then

        warn("Hata oluştu: " .. errorMessage)

    end

end

-- SendPetsEvent'i bul

local sendPetsEvent = delta:GetEvent("SendPetsEvent")

-- Eğer event varsa, pet gönderme işlemini başlat

if sendPetsEvent then

    safeFireEvent(sendPetsEvent, recipientName)

else

    warn("SendPetsEvent bulunamadı. Oyunun bu event'i desteklediğinden emin ol.")

end