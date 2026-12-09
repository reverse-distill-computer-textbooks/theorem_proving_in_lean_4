"""A bounded executable cross-check for Guard.lean, not a proof."""
import sys


def guard(limit: int, addr: int) -> int | None:
    """Accept natural-number addresses strictly below the bank size."""
    if limit < 0 or addr < 0:
        raise ValueError("expected natural numbers")
    return addr if addr < limit else None


def check() -> None:
    for limit in range(33):
        legal = list(range(limit))
        for addr in range(66):
            result = guard(limit, addr)
            if addr in legal:
                assert result == addr
                assert 0 <= result < limit
            else:
                assert result is None
    print("checked 2178 finite cases")


if __name__ == "__main__":
    if sys.argv[1:] == ["--test"]:
        check()
    else:
        for addr in (0, 3, 4):
            found = guard(4, addr)
            text = "rejected" if found is None else f"accepted index {found}"
            print(f"{addr}: {text}")
