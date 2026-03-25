FROM ubuntu

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "def isHappy(n):\n    bef = set()\n    while n != 1 and n not in bef:\n        bef.add(n)\n        t_sum = 0\n        while n > 0:\n            digit = n % 10\n            t_sum += digit ** 2\n            n //= 10\n        n = t_sum\n    return n == 1\nprint(isHappy(19))\nprint(isHappy(2))"]