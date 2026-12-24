using Oscar

refresh = true

const lower_discriminant_exponents = Dict{Int, Int}(11=>42,39=>130,46=>152,25=>86,42=>140,29=>99,8=>32,20=>70,14=>51,31=>105,33=>111,18=>64,26=>89,35=>118,17=>61,44=>146,37=>124,45=>149,13=>48,30=>102,47=>155,32=>108,40=>133,7=>29,9=>36,43=>143,34=>115,38=>127,36=>121,48=>158,12=>45,16=>58,21=>74,10=>39,19=>67,22=>77,6=>26,24=>83,28=>96,5=>23,23=>80,27=>93,41=>136,15=>55)

lower_discriminant_exponents[48] = 43

possible_degs = [12, 16, 20, 24, 32, 36, 40, 48, 54, 56, 60, 64, 72, 80, 84, 88, 96]

if isfile("batch")
  error("batch file `batch` already exists")
end

for d in possible_degs
  if d == 96
    continue
  end
  i = divexact(d, 2)
  for j in 1:number_of_small_groups(d)
    @info d, j
    G = small_group(d, j)
    if is_abelian(G)
      continue
    end
    path = joinpath("nonabelian", "$(d)_$(j)", "$(d)_$(j)")
    if isfile(path * ".result") || isfile(path * ".nfdb")
      @assert isfile(path * ".result") && isfile(path * ".nfdb")
      @assert isfile(path * ".log")
      logfile = path * ".log"
      lastline = last(eachline(logfile))
      if !contains(lastline, "seconds")
        @error "Found an error for $(d)_$(j)"
        @error "Removing all the files"
        rm(path * ".result")
        rm(path * ".nfdb")
        rm(path * ".log")
      else
        @info "Result exists for $(d)_$(j) ... skipping"
        continue
      end
    end

    logfile = path * ".log"
    if isfile(logfile)
      if countlines(logfile) == 0
        @error "Found an error for $(d)_$(j)"
        rm(path * ".log")
      else
        lastline = last(eachline(logfile))
        if !contains(lastline, "seconds")
          @error "Found an error for $(d)_$(j)"
          rm(path * ".log")
        end
      end
    end

    open("batch", "a") do io
      println(io, "ulimit -v 146000000; julia +1.12 --proj=. nonabelian/$(d)_$(j)/$(d)_$(j).jl 2>&1 | tee -a nonabelian/$(d)_$(j)/$(d)_$(j).log")
    end
    l = derived_series(G)
    dlength = length(l)
    elementary_divisors_chain = [convert(Vector{Int}, maximal_abelian_quotient(FinGenAbGroup, quo(l[i], l[i+1])[1])[1] |> elementary_divisors) for i in 1:(dlength-1)]
    galois_group_of_subfields = [small_group_identification(quo(l[1], l[i])[1])  for i in 2:dlength]
    expo = lower_discriminant_exponents[i]

    if !isdir(joinpath(@__DIR__, "nonabelian"))
      mkdir(joinpath(@__DIR__, "nonabelian"))
    end
    dirp = joinpath(@__DIR__, "nonabelian", "$(d)_$(j)")
    if !isdir(dirp)
      mkdir(dirp)
    end

    file = joinpath(@__DIR__, "nonabelian", "$(d)_$(j)", "$(d)_$(j).jl")

    if !refresh && isfile(file)
      continue
      error("file $file already exists")
    end

    open(file, "w") do io
      s = """
include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search_with_relative_group(;
    expo = $(expo),
    elementary_divisors_chain = $(elementary_divisors_chain),
    galois_group_of_subfields = $(galois_group_of_subfields),
    d = $(d),
    dlength = $(dlength),
    out = "$(d)_$(j)",
    script_dir = @__DIR__,
)
"""
      println(io, s)
    end
  end
end
