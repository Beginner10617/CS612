def binary(num):
    x = bin(num)[2:]
    x = '0' * (4 - len(x)) + x;
    return x
def P(num):
    a0, a1, b0, b1 = [int(x) for x in binary(num)]
    return (a0 ^ b0) & (a1 ^ b1)

def G(num):
    a0, a1, b0, b1 = [int(x) for x in binary(num)]
    return (a1 & b1) | (a1 ^ b1) & (a0 & b0)

print("G\tP\ta01-b01")
for i in range(16):
    print(f"{G(i)}\t{P(i)}\t{binary(i)}")
