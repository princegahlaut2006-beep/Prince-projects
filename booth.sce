clc;
clear;

// Inputs
M = input("Enter multiplicand: ");
Q = input("Enter multiplier: ");
n = input("Enter number of bits: ");

// -------- Helper Functions --------

// Convert decimal to n-bit binary (2's complement)
function b = toBinary(x, n)
    if x < 0 then
        x = 2^n + x;
    end
    b = zeros(1, n);
    for i = n:-1:1
        b(i) = modulo(x, 2);
        x = floor(x / 2);
    end
endfunction

// Binary addition
function res = addBinary(a, b, n)
    res = zeros(1, n);
    carry = 0;
    for i = n:-1:1
        sum = a(i) + b(i) + carry;
        res(i) = modulo(sum, 2);
        carry = floor(sum / 2);
    end
endfunction

// 2's complement
function res = twosComp(b, n)
    res = 1 - b; // 1's complement
    one = zeros(1, n); 
    one(n) = 1;
    res = addBinary(res, one, n);
endfunction

// Convert binary to decimal
function d = toDecimal(b)
    n = length(b);
    d = 0;

    if b(1) == 0 then
        // Positive
        for i = 1:n
            d = d + b(i) * 2^(n - i);
        end
    else
        // Negative
        temp = twosComp(b, n);
        for i = 1:n
            d = d + temp(i) * 2^(n - i);
        end
        d = -d;
    end
endfunction

// Print binary neatly
function printBin(label, b)
    printf("%s", label);
    for i = 1:length(b)
        printf("%d", b(i));
    end
endfunction

// -------- Initialization --------

M_bin = toBinary(M, n);
Q_bin = toBinary(Q, n);
A = zeros(1, n);
Q_1 = 0;
M_neg = twosComp(M_bin, n);

// -------- Algorithm --------

printf("\nStep\tA\t\tQ\t\tQ-1\tOperation\n");

for i = 1:n

    Q0 = Q_bin(n);

    if (Q0 == 1 & Q_1 == 0) then
        A = addBinary(A, M_neg, n);
        op = "A = A - M";
    elseif (Q0 == 0 & Q_1 == 1) then
        A = addBinary(A, M_bin, n);
        op = "A = A + M";
    else
        op = "No operation";
    end

    // Print step
    printf("%d\t", i);
    printBin("", A); printf("\t");
    printBin("", Q_bin); printf("\t%d\t%s\n", Q_1, op);

    // Arithmetic Right Shift
    Q_1 = Q_bin(n);
    Q_bin = [A(n) Q_bin(1:n-1)];
    A = [A(1) A(1:n-1)];

end

// -------- Final Result --------

result_bin = [A Q_bin];

printf("\nFinal Binary Result: ");
printBin("", result_bin);

result = toDecimal(result_bin);
printf("\nFinal Decimal Result = %d\n", result);
