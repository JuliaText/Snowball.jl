using Snowball
using Test

@testset "Snowball.jl" begin

    algs = stemmer_types()
    @test !isempty(algs)
    @test length(algs) >= 26
    @test "english" in algs

    for alg in algs
        stmr = Stemmer(alg)
        @test stmr.cptr != C_NULL
        Snowball.release(stmr)
    end

    test_cases = Dict{String, Any}(
        "english" => Dict{AbstractString, AbstractString}(
            "working" => "work",
            "worker" => "worker",
            "aβc" => "aβc",
            "a∀c" => "a∀c",
            "fishes" => "fish",
            "fishing" => "fish",
            "fish" => "fish",
            "fisher" => "fisher",
        )
    )

    for (alg, test_words) in test_cases
        stmr = Stemmer(alg)
        for (n,v) in test_words
            @test v == stem(stmr, n)
        end
    end
    stmr = Stemmer("english")
    @test  stem_all(stmr, "The fisher is fishing the fishes") == "The fisher is fish the fish"

    @test stem(stmr, [ "The", "fishers", "are", "fishing", "the", "fishes"]) ==
        [ "The", "fisher", "are", "fish", "the", "fish"]
end

@testset "Fixes" begin
    @test stemmer_types() isa Vector{String}

    # any AbstractString as input
    stmr = Stemmer(SubString("xenglish", 2), SubString("UTF_8", 1))
    @test stmr.alg == "english"
    @test stem(stmr, SubString("xxfishes", 3)) == "fish"
    @test stem(stmr, Test.GenericString("fishing")) == "fish"
    @test stem(stmr, SubString.(["fishers", "fishing"])) == ["fisher", "fish"]

    @test sprint(show, stmr) == "Stemmer algorithm:english encoding:UTF_8"  # no trailing newline
    @test_throws ErrorException Stemmer("no-such-language")
    @test_throws ErrorException Stemmer("english", "no-such-encoding")

    # used to crash with a segmentation fault
    Snowball.release(stmr)
    @test_throws ErrorException stem(stmr, "fishing")
    Snowball.release(stmr)  # releasing twice is allowed
end

include("aqua.jl")
