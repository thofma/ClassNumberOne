include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 133,
    elementary_divisors_chain = [[4, 4], [5]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(16, 2), (80, 30)],
    d = 80,
    dlength = 3,
    out = "80_30",
    script_dir = @__DIR__,
)
