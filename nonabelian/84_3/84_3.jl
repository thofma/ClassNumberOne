include(joinpath(@__DIR__, "..", "..", "nonabelian_search.jl"))

@time run_search(;
    expo = 140,
    elementary_divisors_chain = [[28], [3]],
    galois_group_of_subfields = Tuple{ZZRingElem, ZZRingElem}[(28, 2), (84, 3)],
    d = 84,
    dlength = 3,
    out = "84_3",
    script_dir = @__DIR__,
)
