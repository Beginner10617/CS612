def binary(num, sz=4):
    x = bin(num)[2:]
    x = "0" * (sz - len(x)) + x
    return x


def hexadecimal(binar: str, sz: int) -> str:
    x = hex(eval("0b" + binar))[2:]
    return "0" * (sz - len(x)) + x


def P(num):
    a0, a1, b0, b1 = [int(x) for x in binary(num)]
    return (a0 ^ b0) & (a1 ^ b1)


def G(num):
    a0, a1, b0, b1 = [int(x) for x in binary(num)]
    return (a1 & b1) | (a1 ^ b1) & (a0 & b0)


if __name__ == "__main__":
    INIT = 0
    print("G\tP\ta01-b01")
    for i in range(16):
        g, p = G(i), P(i)
        print(f"{g}\t{p}\t{binary(i)}")
        INIT = p * (1 << i) + INIT
        INIT = g * (1 << (i + 32)) + INIT
    bINIT = binary(INIT, 64)
    #   print(f"INIT = 64'b{bINIT}")
    print(f"INIT = 64'h{hexadecimal(bINIT, 16)}")
