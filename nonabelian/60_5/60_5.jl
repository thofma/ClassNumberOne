include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 102,
    elementary_divisors_chain = Vector{Int64}[],
    galois_group_of_subfields = Any[],
    d = 60,
    dlength = 1,
    out = "60_5",
    script_dir = @__DIR__,
)
