        CHARACTER low*3

        WRITE(*,*)'1..2 # Number of tests in this program'
        WRITE(*,*)'ok 1 - Hello from ' // PACKAGE_STRING

        CALL upcase('low',low,3)
        IF (low .EQ. 'LOW') THEN
                WRITE(*,*)'ok 2 - low now is ' // low
        ELSE
                WRITE(*,*)'not ok 2 - low now is ' // low
                ERROR STOP
        ENDIF
        END
