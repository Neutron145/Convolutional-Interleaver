include("../src/ConvolutionalInterleaver.jl")
using .ConvolutionalInterleaver
using Test


@testset "Корректность выброса исключений" begin
    @test_throws ArgumentError Interleaver(0, 2, 0)
    @test_throws ArgumentError Interleaver(-4, 2, 0)
    @test_throws ArgumentError Interleaver(10, -2, 0)
end


@testset "Корректность работы параметризации типов" begin
    # Эталон взят из документации к Simulink (https://www.mathworks.com/help/comm/ug/interleaving.html#a1038936599b3)
    @test process(Interleaver(3, 1, 0), [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]) == [1, 0, 0, 4, 2, 0, 7, 5, 3, 10]
    @test process(Interleaver(3, 1, 0.0), [1.0, 2.5, 3.4, 4.0, 5.0, 6.0, 7.0, 8.0, 9.0, 10.0]) == [1.0, 0.0, 0.0, 4.0, 2.5, 0.0, 7.0, 5.0, 3.4, 10.0]
end

@testset "Корректность работы при нестандартных случаях" begin
    @test process(Interleaver(4, 1, 0), Int[]) == Int[]
end