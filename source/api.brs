function getMovies() as Object
    print "getMovies() called"

    file = ReadAsciiFile("pkg:/source/assets/test.txt")
    print "TEST FILE:", file

    path = "pkg:/source/assets/movies.json"
    file = ReadAsciiFile(path)

    if file = invalid or file = ""
        print "ERROR: could not read " + path
        return []
    end if

    json = ParseJson(file)
    if json = invalid
        print "ERROR: JSON invalid"
        return []
    end if

    return json
end function