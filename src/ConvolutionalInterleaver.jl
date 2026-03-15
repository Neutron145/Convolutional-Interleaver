module ConvolutionalInterleaver
export Interleaver, process


"""
    Interleaver

Свёрточный перемеживатель для перестановки значений входного сигнала. Используется для обработки пакетных ошибок  
с помощью сдвиговых регистров.

# Аргументы
- `num_registers::Int`: количество сдвиговых регистров
- `length_step::Int`: размер шага, на который увеличивается длина каждого последующего регистра
- `init_condition::Number`: начальное значение, которым заполняются сдвиговые регистры
"""
mutable struct Interleaver{T <: Number} 
    num_registers::Int
    length_step::Int
    init_condition::T
    registers::Vector{Vector{T}}
    current_register::Int
end


function Interleaver(num_registers, length_step, init_condition::T) where T <: Number
    if num_registers <= 0
        throw(ArgumentError("количество регистров должно быть положительным"))
    end
    if length_step < 0
        throw(ArgumentError("длина шага для размеров регистров должна быть положительной"))
    end
    registers = Vector{Vector{T}}()
    for i in 0:num_registers - 1
        register = fill(init_condition, i * length_step)
        push!(registers, register)
    end
    return Interleaver(num_registers, length_step, init_condition, registers, 1) 
end


function _step(interleaver::Interleaver{T}, x::T) where T
    if interleaver.current_register == 1
        y = x
    else
        y = popfirst!(interleaver.registers[interleaver.current_register])
        push!(interleaver.registers[interleaver.current_register], x)
    end
    
    interleaver.current_register = mod(interleaver.current_register, interleaver.num_registers) + 1
    return y
end

"""
    process(interleaver::Interleaver, x::Vector{T})
    process(interleaver::Interleaver, x::T)

Перемеживает входной сигнал `x` с помощью свёрточного перемеживателя `interleaver`.

# Пример
```julia
inter = Interleaver(3, 1, 0);
result = process(inter, [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
```
"""
function process(interleaver::Interleaver{T}, x::Vector{T}) where T
    return [_step(interleaver, value) for value in x] 
end

function process(interleaver::Interleaver{T}, x::T) where T
    return _step(interleaver, x)
end

end # module ConvolutionalInterleaver
