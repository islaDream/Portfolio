using Franklin
include("src/engraving.jl")
cd(@__DIR__)
mkpath("docs")
function cases()
    items = [
        ("MedEval3D.jl",26,"Numerical accuracy","I compared similarity scores with independent calculations and **fixed nine defects**, including one that overstated the agreement between two images."),
        ("MedImages.jl",79,"Automated testing","I restored seven groups of skipped checks. The suite grew from **563 to 1,637 tests** while runtime fell from **31 to 12 minutes**."),
        ("MedPipe3D.jl",44,"Workflow validation","Tests were passing without loading the package. I ran the full workflow with synthetic scans and **submitted fixes for 11 defects**."),
        ("MedEye3d.jl",36,"Issue reporting","I reported **21 defects** to the maintainers and documented how to reproduce each one.")
    ]
    join(["""<details><summary><span>$name</span><small>$area</small></summary>
    <div>$(fd2html(copy))<a href="https://github.com/JuliaHealth/$name/pull/$pr">View pull request ↗</a></div></details>""" for (name,pr,area,copy) in items],"\n")
end
include("src/companies.jl")
html=replace(read("src/page.html",String),"{{companies}}"=>companies(),"{{cases}}"=>cases(),"{{style}}"=>read("src/style.css",String))
write("docs/index.html",html)
write("docs/bank.svg",engraving())
touch("docs/.nojekyll")
