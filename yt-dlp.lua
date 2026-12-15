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
    local cmd = '/opt/homebrew/bin/yt-dlp -f bestaudio --print "%(title)s" --print "%(uploader)s" --print "%(url)s" "' .. url .. '" 2>/tmp/vlc_ytdlp.log'

    local file = io.popen(cmd, 'r')
    if not file then
        error("Не удалось запустить yt-dlp")
    end

    local lines = {}
    for line in file:lines() do
        if line ~= "" then
            table.insert(lines, line)
        end
    end
    file:close()

    local tracks = {}
    for i = 1, #lines, 3 do
        local track_title = lines[i]
        local track_author = lines[i + 1]
        local stream_url = lines[i + 2]
        if stream_url then
            table.insert(tracks, {
                path   = stream_url,
                name   = track_title,
                title  = track_title,
                artist = track_author
            })
        end
    end

    if #tracks == 0 then
        error("yt-dlp не вернул ссылку. Подробности в /tmp/vlc_ytdlp.log")
    end

    return tracks
end
