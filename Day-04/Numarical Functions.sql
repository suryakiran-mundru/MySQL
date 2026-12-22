-- Numerical Functions

-- Absolute Value
select abs(-30), abs(30);

-- Ceiling / RoundUp
select ceil(12.3), ceil(-12.8);

-- Floor/ RoundDown
select floor(12.8), floor(-12.4);

-- Round
select round(12.976,2), round(12.4565,3);

-- Power / Exponent
select power(2,4);

-- Truncate
select truncate(123.4567,2), truncate(123.45678,3);

-- SQRT
select sqrt(625);

-- Modulus
select mod(90,4) as mod_division;

-- Random number
select rand(), rand(8);

-- Pi Constant
select pi();

-- sign
select sign(-25), sign(0), sign(25);

-- Greatest value
select greatest(10,25,7,34,10,90);

-- least value
select least(10,25,7,34,10,90);