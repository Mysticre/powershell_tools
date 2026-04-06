# 1. 讀取文字檔並把所有碎片黏成一條超長字串 (更改custom.txt 16hex檔案)
$hexString = (Get-Content "custom.txt" -Raw).Replace(" ", "").Replace("`r", "").Replace("`n", "").Trim()

if ($hexString.Length % 2 -ne 0) {
    Write-Error "HEX 字串長度必須為偶數！請檢查 custom.txt 內容。"
    return
}

# 2. 建立一個空的位元組陣列 (Byte Array)
$byteArray = new-object byte[] ($hexString.Length / 2)

# 3. 每兩個 HEX 字元轉成一個位元組 (這就是還原成機器碼的過程)
for ($i = 0; $i -lt $hexString.Length; $i += 2) {
    $byteArray[$i / 2] = [Convert]::ToByte($hexString.Substring($i, 2), 16)
}

# 4. 把這堆位元組寫入硬碟，變成真正的檔案   (更改restored_database.kdbx
[System.IO.File]::WriteAllBytes("restored_database.kdbx", $byteArray)