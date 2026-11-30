# %% 
# Exercise 1, compare files
def comparefiles(path1, path2):
    
    # Open files
    file1 = open(path1, "r")
    file2 = open(path2, "r")
        
    # Loop until all lines read or if lines are not the same             
    while True:
        
        # Read next line
        line1 = file1.readline()
        line2 = file2.readline()
        
        # If both files end at the same time return True
        if line1 == line2 and line1 == "":
            # Close files to save memory
            file1.close()
            file2.close()
            return True
        
        # If lines don't match return False
        if line1 != line2:
            # Close files to save memory
            file1.close()
            file2.close()
            return False
    
# Test    
print(comparefiles("ADMData/file1.txt","ADMData/file2.txt"))
print(comparefiles("ADMData/file1.txt","ADMData/file3.txt"))

        
# %%
# Exercise 2, read all suffixes length 2 and count their occurence

# Define function (use altered dictionary creation from Seminar 10)
def suffix_reader(d):
    
    # Create dictionary to save suffixes
    dictionary = {}
    
    # Loop over every string in list of strings
    for string in d:
        suffix = string[-2:].lower() # Takes last 2 characters, make lower to neglect case difference
        
        # Check if suffix is at least 2 characters long, else continue
        if len(suffix) < 2:
            continue # Go to next loop
        
        # If suffix already seen add to counter, else add to dictionary
        if suffix in dictionary:
            dictionary[suffix] = dictionary[suffix] + 1
        else:
            dictionary[suffix] = 1

    return dictionary

# Test algorithm
d = ["Voltaire", "the", "great", "writer", "and", "poet", "was", "born", "in", "1694", "as", "François-Marie", "Arouet"]

# Test
suffix_reader(d)

# %%
# Exercise 3, make dictionary per age out of dictionary

# Define function (use altered dictionary creation from last exercise)
def order_by_age(d):
    
    # Create dictionary to save ages
    dictionary = {}
    
    # Loop over every string in dictionary
    for name in d:
        
        # Get the age of name
        age = d[name]
        
        # If age already seen add name, else add to dictionary
        if age in dictionary:
            dictionary[age].add(name)
        else:
            dictionary[age] = {name}


    return dictionary

# Test
test = {"Mary":25, "Karl":35, "James":20, "Stacy":25, "Johanna":37, "Ari":35}
order_by_age(test)