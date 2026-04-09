def convertion(minutes):
    hours = minutes // 60
    remaining = minutes % 60
    if hours == 1:
        return f"{hours} hr {remaining} minutes"
    else:
        return f"{hours} hrs {remaining} minutes"


print(convertion(130))
print(convertion(110))

