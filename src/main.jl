include("ConvolutionalInterleaver.jl")
using .ConvolutionalInterleaver

input_signal = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
inter = Interleaver(3, 1, 0)
result = process(inter, input_signal)

print(result, '\n')