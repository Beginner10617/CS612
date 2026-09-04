from table_A import binary, hexadecimal


def P_star(num):
    p45, p23, p01 = [int(i) for i in binary(num, 3)]
    return not (p45 & p23 & p01)


if __name__ == "__main__":
    INIT = 0
    print("P*\tp45-p23-p01")
    for i in range(8):
        p_s = P_star(i)
        INIT = p_s * (1 << i) + INIT
        print(f"{int(p_s)}\t{binary(i, 3)}")
    bINIT = binary(INIT, 64)
    #   print(f"INIT = 64'b{bINIT}")
    print(f"INIT = 64'h{hexadecimal(bINIT, 16)}")
