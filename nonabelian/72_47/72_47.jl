include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 121,
    elementary_divisors_chain = [[3, 6], [2, 2]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(18, 5), (72, 47)],
    d = 72,
    dlength = 3,
    out = "72_47",
    script_dir = @__DIR__,
)
