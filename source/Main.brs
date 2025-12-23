'*************************************************************
'** App by italo Rodri. Dev.
'*************************************************************

sub Main()
    print "APP START"

    screen = CreateObject("roSGScreen")
    port = CreateObject("roMessagePort")
    screen.setMessagePort(port)

    scene = screen.CreateScene("HomeScene")
    screen.show()

    while true
        msg = wait(0, port)
        if type(msg) = "roSGScreenEvent"
            if msg.isScreenClosed()
                print "SCREEN CLOSED"
                return
            end if
        end if
    end while
end sub

