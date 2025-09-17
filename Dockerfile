FROM ubuntu:latest

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n: int) -> bool:\n\
    def get_next(num: int) -> int:\n\
        total = 0\n\
        while num > 0:\n\
            digit = num % 10\n\
            total += digit * digit\n\
            num //= 10\n\
        return total\n\n\
    seen = set()\n\
    while n != 1 and n not in seen:\n\
        seen.add(n)\n\
        n = get_next(n)\n\
    return n == 1\n\n\
print(isHappy(19))\n\
print(isHappy(2))\
"]