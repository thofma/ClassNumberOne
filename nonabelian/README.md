# Nonabelian searches

Run each group script from `Public` as before, for example:

```bash
julia +1.12 --proj=. nonabelian/64_180/64_180.jl
```

Each standard group script contains its original search parameters and calls a
shared implementation in `../nonabelian_search.jl`. Input databases, output
paths, batch commands and the refusal to overwrite existing results are
unchanged. `script_generator_generator.jl` now emits these short scripts.

The original scripts contained three search variants. They remain separate to
preserve their existing function calls, arguments and check order:

- `run_search_with_identification`: normality check and `find_small_group`.
- `run_search`: exact `_is_small_group` test.
- `run_search_with_relative_group`: the existing relative group filter and
  automorphism reuse path, currently used by `64_180` and the generator template.

The existing helpers in `../field_search_support.jl` are unchanged. The
specialized searches under `96/` are unchanged. Groups still run independently;
this refactor does not introduce a combined batch search.
