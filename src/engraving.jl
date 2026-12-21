using Random
function engraving()
    rng = Xoshiro(22)
    io = IOBuffer()
    p(s) = println(io,s)
    ink = "#183748"
    paper = "#faf8f1"
    grey = "#dadfd7"
    line(x,y,a,b,w=1) = p("""<path d="M$x $y L$a $b" stroke-width="$w"/>""")
    rect(x,y,w,h,c=paper) = p("""<rect x="$x" y="$y" width="$w" height="$h" fill="$c"/>""")
    p("""<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 530" fill="none" stroke="$ink" stroke-linejoin="round">
    <defs>
    <pattern id="h" patternUnits="userSpaceOnUse" width="4" height="4"><path d="M0 4L4 0" stroke="$ink" stroke-width=".85"/></pattern>
    <pattern id="brick" patternUnits="userSpaceOnUse" width="32" height="14"><path d="M0 0H32M0 7H32M0 0V7M16 7V14" stroke="$ink" stroke-width=".55"/></pattern>
    <g id="leaf"><path d="M0 0q3 -6 6 -2t6 0m-9 3l6 -2m-3 4l8 -3" stroke-width="1.1"/></g>
    <g id="col">
    <path fill="$paper" d="M-14 0H14L17 183H-17Z"/>
    """)
    for i in -6:6
        line(2i,0,2.5i,183,i>2 ? 1.9 : 0.85)
    end
    for (width,y,h,c) in [(23,-7,4,grey),(21,-3,5,paper),(17,2,7,"url(#h)"),(16,10,3,paper),(17,178,4,grey),(20,182,4,paper),(22,186,6,grey)]
        rect(-width,y,width*2,h,c)
    end
    p("""<path d="M-20 2q6 15 11 5t-11 -5M20 2q-6 15 -11 5t11 -5" fill="$paper"/>
    </g></defs>
    <circle cx="418" cy="226" r="209" fill="#e9b765" stroke="none"/>
    """)
    for (x,y,w) in [(134,148,180),(460,98,165),(40,226,189),(485,246,225),(170,65,99)]
        for j in 1:10
            line(x+rand(rng,0:65),y+j*3,x+w-rand(rng,0:55),y+j*3,.55)
        end
    end
    for (x,y,s) in [(148,110,1),(188,85,.8),(115,76,.55),(568,157,.68),(602,137,1),(639,167,.55)]
        p("""<path transform="translate($x $y) scale($s)" d="M-16 -7Q-5 -7 0 0Q4 -10 15 -12Q5 -7 0 3Z" fill="$ink"/>""")
    end
    function bush(x,y,r)
        p("""<circle cx="$x" cy="$y" r="$r" fill="$grey" stroke="none"/>""")
        for j in 1:round(Int, r^2/23)
            t=rand(rng)*2pi
            a=r*sqrt(rand(rng))
            u=round(Int,x+a*cos(t))
            v=round(Int,y+a*sin(t))
            p("""<use href="#leaf" x="$(u-7)" y="$v"/>""")
        end
    end
    for (x,y,r) in [(99,333,47),(150,292,45),(619,296,45),(666,333,50)]
        bush(x,y,r)
    end
    rect(136,275,488,181)
    rect(136,275,488,181,"url(#brick)")
    for x in [156,202,528,574]
        rect(x,314,30,91,grey)
        rect(x+4,319,22,83,ink)
        for j in 1:9
            p("""<path d="M$(x+5) $(319+j*8)h20" stroke="$paper" stroke-width=".8"/>""")
        end
        rect(x-3,307,36,6)
        rect(x-3,404,36,5)
    end
    for (y,h,w,c) in [(277,9,504,grey),(286,6,496,"url(#h)"),(268,8,518,paper),(417,9,504,grey),(448,9,504,grey)]
        rect(380-w÷2,y,w,h,c)
    end
    rect(230,223,300,207,grey)
    rect(230,223,300,207,"url(#h)")
    for x in 260:60:500
        rect(x-18,292,36,132)
        rect(x-14,296,28,128,ink)
        for j in 1:4
            rect(x-12,270+j*30,24,25,"url(#h)")
        end
        rect(x-16,249,32,30,ink)
        rect(x-12,253,24,22,"url(#h)")
    end
    for x in 230:60:530
        p("""<use href="#col" x="$x" y="234"/>""")
    end
    for (y,h,w,c) in [(189,37,350,paper),(192,7,360,grey),(199,5,354,"url(#h)"),(222,5,358,grey),(227,3,352,paper)]
        rect(380-w÷2,y,w,h,c)
    end
    for x in 212:7:550
        rect(x,204,4,4,ink)
    end
    for y in [211,218]
        line(210,y,550,y,.6)
    end
    p("""<path d="M183 192L380 95L577 192Z" fill="$paper" stroke-width="2"/>
    <path d="M192 191L380 100L568 191Z" fill="url(#h)"/>
    <path d="M209 189L380 108L551 189Z" fill="$paper"/>
    <path d="M229 185L380 115L531 185Z" fill="url(#brick)"/>
    <circle cx="380" cy="154" r="24" fill="$paper"/><circle cx="380" cy="154" r="20" fill="url(#h)"/>""")
    for j in 0:23
        p("""<path transform="rotate($(j*15) 380 154)" d="M380 154v17" />""")
    end
    for i in 0:6
        rect(201-10i,426+7i,358+20i,7,i%2==0 ? grey : paper)
        line(201-10i,428+7i,559+10i,428+7i,.65)
    end
    for (x,y,r) in [(80,413,45),(130,423,44),(182,448,28),(654,407,55),(602,438,32),(705,439,32),(48,445,25)]
        bush(x,y,r)
    end
    for j in 1:40
        x=rand(rng,16:645)
        y=rand(rng,473:493)
        line(x,y,x+rand(rng,24:105),y,rand(rng,[.55,.8,1.3]))
    end
    line(50,473,724,473,2)
    p("</svg>")
    String(take!(io))
end
