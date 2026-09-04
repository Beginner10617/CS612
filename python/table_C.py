from table_A import binary, hexadecimal


def S(num):
    c0, a0, a1, b0, b1 = [int(i) for i in binary(num, 5)]
    sum_ = c0 + a0 + b0 + a1 * 2 + b1 * 2
    return [(sum_ >> 1) & 1, sum_ & 1]


if __name__ == "__main__":
    INIT = 0
    print("S1\tS0\t\tc0-a01-b01")
    for i in range(32):
        s1, s0 = S(i)
        print(f"{s1}\t{s0}\t\t{binary(i, 5)}")
        INIT = s0 * (1 << i) + INIT
        INIT = s1 * (1 << (i + 32)) + INIT
    bINIT = binary(INIT, 64)
    #   print(f"INIT = 64'b{bINIT}")
    print(f"INIT = 64'h{hexadecimal(bINIT, 16)}")
