function probe()
    if vlc.access == "http" or vlc.access == "https" then
        local peeklen = 9
        local s = ""
        while string.len(s) < 9 do
            s = string.lower(string.gsub(vlc.peek(peeklen), "%s", ""))
            peeklen = peeklen + 1
        end
        return s == "<!doctype"
    end
    return false
end

function parse()
    local url = vlc.access .. "://" .. vlc.path
    local cmd = '/opt/homebrew/bin/yt-dlp -f bestaudio -g "' .. url .. '" 2>/tmp/vlc_ytdlp.log'

    local file = io.popen(cmd, 'r')
    if not file then
        error("Не удалось запустить yt-dlp")
    end

    local tracks = {}
    for stream_url in file:lines() do
        if stream_url ~= "" then
            table.insert(tracks, { path = stream_url })
        end
    end
    file:close()

    if #tracks == 0 then
        error("yt-dlp не вернул ссылку. Подробности в /tmp/vlc_ytdlp.log")
    end

    return tracks
end
