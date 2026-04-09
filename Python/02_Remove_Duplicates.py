def rduplicates(s):
    result = ""
    for i in s:
        if i not in result:
            result += i
    return result


print(rduplicates("programming"))
print(rduplicates("hello"))
print(rduplicates("aabbcc"))
