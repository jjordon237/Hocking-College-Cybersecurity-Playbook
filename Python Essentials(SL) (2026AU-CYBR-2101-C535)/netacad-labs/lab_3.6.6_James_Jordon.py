my_list = [1, 2, 4, 4, 1, 4, 2, 6, 2, 9]
#Start by creating a temporary empty list.
special_list = []
#Examine the original list, element by element.
for number in my_list:
    if number not in special_list:
        special_list.append(number)
# Replace my list for OG list.
my_list = special_list
#
print("The list with special elements only:")
print(my_list)
