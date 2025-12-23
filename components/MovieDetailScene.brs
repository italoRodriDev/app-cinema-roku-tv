sub init()
    m.poster = m.top.findNode("poster")
    m.title = m.top.findNode("title")
    m.overview = m.top.findNode("overview")
    m.qr = m.top.findNode("qr")

    m.top.observeField("movie", "loadMovie")
end sub

sub loadMovie()
    movie = m.top.movie
    m.poster.uri = movie.HDPosterUrl
    m.title.text = movie.title
    m.overview.text = movie.overview

    qrUrl = "https://api.qrserver.com/v1/create-qr-code/?size=300x300&data=" + movie.buyUrl
    m.qr.uri = qrUrl
end sub