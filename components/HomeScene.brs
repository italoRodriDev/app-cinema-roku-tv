sub init()
    m.grid = m.top.findNode("grid")
    m.grid.observeField("itemSelected", "onItemSelected")

    movies = getMovies()
    content = createObject("roSGNode", "ContentNode")

    for each movie in movies
        item = content.createChild("ContentNode")
        item.title = movie.title
        item.HDPosterUrl = movie.poster
        item.overview = movie.overview
        item.duration = movie.duration
        item.rating = movie.duration
        item.buyUrl = movie.buyUrl  
    end for

    m.grid.content = content
end sub

sub onItemSelected() 
    index = m.grid.itemSelected
    movie = m.grid.content.getChild(index)

    scene = m.top.getScene()
    details = scene.createChild("MovieDetailsScene")
    details.movie = movie
end sub