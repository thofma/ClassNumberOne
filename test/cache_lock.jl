using Test
import FileWatching
include(joinpath(@__DIR__, "..", "cache_lock.jl"))

@testset "Polling cache locks" begin
    mktempdir() do directory
        path = joinpath(directory, "cache.pid")
        owner = FileWatching.mkpidlock(path)
        entered = Ref(false)
        waiter = @async with_cache_lock(path; poll_interval = 0.01) do
            entered[] = true
            @test isfile(path)
            :acquired
        end
        try
            sleep(0.1)
            @test !entered[]
            @test !istaskdone(waiter)
            @test isfile(path)
        finally
            close(owner)
        end
        completed = timedwait(() -> istaskdone(waiter), 5; pollint = 0.01)
        @test completed == :ok
        if completed == :ok
            @test fetch(waiter) === :acquired
            @test entered[]
            @test !isfile(path)
        end

        @test with_cache_lock(() -> false, path) === false
        @test !isfile(path)
        failure = ErrorException("callback failed")
        caught = try
            with_cache_lock(path) do
                throw(failure)
            end
        catch error
            error
        end
        @test caught === failure
        @test !isfile(path)
        @test with_cache_lock(() -> 42, path) == 42
        @test_throws Base.IOError with_cache_lock(() -> nothing, joinpath(directory, "missing", "cache.pid"))

        counter = joinpath(directory, "counter")
        write(counter, "0")
        helper = abspath(joinpath(@__DIR__, "..", "cache_lock.jl"))
        code = """
        include(ARGS[1])
        for i in 1:5
            with_cache_lock(ARGS[2]; poll_interval = 0.01) do
                value = parse(Int, read(ARGS[3], String))
                sleep(0.02)
                write(ARGS[3], string(value + 1))
            end
        end
        """
        processes = [run(`$(Base.julia_cmd()) --project=. --startup-file=no --history-file=no -e $code $helper $path $counter`; wait = false) for _ in 1:3]
        completed = timedwait(() -> all(process_exited, processes), 30; pollint = 0.05)
        @test completed == :ok
        if completed != :ok
            foreach(kill, filter(process_running, processes))
        end
        for process in processes
            wait(process)
            @test success(process)
        end
        @test read(counter, String) == "15"
        @test !isfile(path)
    end
end
