# Public portfolio only. Reference the actual engagement for each organisation.
function companies()
    entries = [
        ("dga.png","Dass Gupta &amp; Associates","Articleship"),
        ("samsung.svg","Samsung C&amp;T","Audit client"),
        ("indian.png","Indian Bank","Audit client"),
        ("posco2.svg","POSCO International","Audit client"),
        ("jaypee.jpg","Jaiprakash Associates","Audit client"),
        ("julia.png","JuliaHealth","Research"),
        ("numfocus.png","NumFOCUS","JuliaHealth grant funder"),
        ("cwc3.png","Central Warehousing Corporation","Audit client"),
        ("","BLG International","Audit client"),
        ("safex.png","Hindustan Glass Works","Audit client"),
        ("","NIEI Academy","Social work internship")
    ]
    row = join(map(entries) do (file,name,role)
        mark = isempty(file) ? name : """<img src="marks/$file" alt="$name">"""
        caption = file in ("dga.png","jaypee.jpg","julia.png","safex.png") ? "$name · $role" : role
        """<li><div>$mark</div><span>$caption</span></li>"""
    end)
    """<ul>$row</ul><ul aria-hidden="true">$row</ul>"""
end
