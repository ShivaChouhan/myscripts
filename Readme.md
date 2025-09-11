Here are the complete and detailed notes from the video "Master SHELL SCRIPTING in ONE VIDEO 🔥 for Beginners [HINDI] | MPrashant", covering all topics and examples discussed:

## Introduction to Shell Scripting

This video provides a complete course on shell scripting, starting from the basics, and is helpful for anyone regardless of their prior knowledge or domain. It includes over 40 scripts and more than five hours of content, including real-life projects used in corporate environments.

---

## Hardware, Operating System, and Shell

At the center of a system is the **hardware**, which includes components like CPU, processor, hard disk, and RAM. An **operating system (OS)** is installed on top of the hardware to allow users to interact with the machine. The **shell** acts as a user interface that allows you to interact or communicate with the hardware by executing commands through a terminal.

---

## Types of Shells

Several types of shells exist, including:
*   **Bash (Bourne Again SHell)**: This is the most commonly used shell today, often leading people to refer to shell scripting as Bash scripting.
*   **SH (Bourne Shell)**: An older version of the shell.
*   **KSH (KornShell)**: Another type of shell.
*   **TSH (TENEX C Shell)**: A shell with interactive features.
*   **Fish (Friendly Interactive SHell)**: Known for its user-friendly interactive features.
*   **Zsh (Z Shell)**: An extended version of Bash with more advanced features, often the default on macOS.

---

## Checking Default Shell and Available Shells

You can check your default shell using the `echo` command with the `$$` variable, which typically returns `bash`. To see a list of all supported shells on your Linux distribution, you can check the `/etc/shells` file.

---

## Basic Shell Scripting Definition

**Shell scripting** consists of a set of commands to perform a task. It involves creating a simple file, writing various commands and conditions within it, and then executing that file like a command. When the file is executed, all the commands and instructions inside it run at once.

---

## Benefits of Shell Scripting

Shell scripting offers several advantages:
*   **Automation**: It allows you to automate repetitive tasks, such as performing 20-25 tasks at once by simply running a single script.
*   **Reusability**: Once a script is created, it can be used repeatedly without needing to re-enter all the commands manually.
*   **Scheduling**: Scripts can be scheduled to execute automatically at a particular date and time, even when you are not present at the terminal.

---

## First Basic Script (Hello World)

### Steps to Create a Script
1.  **Create a directory**: Use `mkdir my_scripts` to create a dedicated folder for your scripts.
2.  **Navigate into the directory**: Use `cd my_scripts` to enter the newly created folder.
3.  **Create the script file**: Use `vi 01_basic.sh` to create and open the script file in the `vi` editor. The `.sh` extension is recommended for readability, though not mandatory for the script to run.
4.  **Enter insert mode**: Press `i` to start typing in `vi` editor.
5.  **Add the Shebang line**: The first line of a shell script is the **Shebang line** `#! /bin/bash`. This line tells the system which interpreter to use for executing the script, typically `bash`. While not mandatory, it's a recommended standard practice.
6.  **Add the `echo` command**: Use `echo "Hello World"` or `echo "Hey Buddy"` to print output to the terminal.
7.  **Save and exit**: Press `Esc`, then type `:wq` and press `Enter` to save and quit the `vi` editor.

### How to Run a Script
There are two primary ways to run a shell script:

1.  **Using the shell name**:
    *   Execute the script by specifying the shell interpreter, e.g., `bash 01_basic.sh`. This method does not require execute permissions on the script file.

2.  **Using execute permission**:
    *   **Check permissions**: Use `ls -ltr` to view file permissions. Permissions are displayed in three sets: user, group, and others. `x` denotes execute permission.
    *   **Grant execute permission**: Use `chmod +x 01_basic.sh` to add execute permission to the script file. The file color may change to green in the terminal, indicating it's executable.
    *   **Run the script**: Execute the script using `./01_basic.sh`. The `./` signifies the current directory.

### Running a Script from a Different Location
To run a script from a location other than the current directory, provide the full path to the script, e.g., `/home/paul/my_scripts/01_basic.sh`.

---

## Comments

Comments are very helpful and useful in shell scripting for describing the script and providing more information about its functionality.

*   **Single-line comments**: Start the line with a hash symbol (`#`).
    *   Example: `# This is a single-line comment`  
*   **Multi-line comments**: Start with `<< COMMENT` (or any chosen word) and end with `COMMENT` on a new line.
    *   Example:
        ```bash
        << COMMENT
        This is a multi-line
        comment.
        COMMENT
        ```  

---

## Variables

**Variables** are like containers or boxes used to store information or values, which can then be reused, referenced, or modified throughout the script.

### How to Define Variables
Define a variable by giving it a name, followed by an equal sign (`=`), and then the value.
*   Example: `a=10`  
*   For strings, it's good practice to use double quotes, e.g., `name="Prashant"`.
*   Example: `age=28`  

### How to Use/Print Variables
To use or print a variable, prefix its name with a dollar sign (`$`).
*   Example: `echo "My name is $name and age is $age"`   

### Modifying Variable Values
The value of a variable can be changed within the script after it has been defined.
*   Example:
    ```bash
    name="Prashant"
    echo "My name is $name" # Output: My name is Prashant
    name="Paul"
    echo "My name is $name" # Output: My name is Paul
    ```   

### Storing Command Output in Variables
The output of a command can be stored in a variable by enclosing the command in `$(command)`.
*   Example: `hostname=$(hostname)` will store the machine's hostname in the `hostname` variable.

### Constant Variables (`readonly`)
To prevent a variable's value from being changed throughout the script, declare it as `readonly`.
*   Example: `readonly college="Metro"`  
*   Attempting to change a `readonly` variable will result in an error.

```bash
#!/bin/bash

#constant variable

readonly college=svce

echo "my college is $college"

college=mit

echo "my college is $college"

```

---

## Arrays

**Arrays** are used to store multiple values within a single variable, especially when dealing with a large number of values (e.g., 10, 20, 30) where creating individual variables would be impractical. Values in an array can be retrieved using their **index number**.

### How to Define an Array
In shell scripting, arrays are defined by enclosing space-separated values within parentheses `()`.
*   Example: `my_array=(1 20 30.5 "Hello" "Hey Buddy")`   
*   Arrays can store different data types (numbers, decimals, strings) easily.

### Accessing Array Elements
Array indices start from `0`. To access a specific value, use the syntax `${array_name[index]}`.
*   Example: `echo "${my_array[3]}"` would print "Hello" from the example array.

### Accessing All Values
To retrieve all values from an array, use `${array_name[*]}` or `${array_name[@]}`.
*   Example: `echo "All the values in array are: ${my_array[*]}"`  

### Getting the Length of an Array
To find the number of values (length) in an array, use `${#array_name[*]}` or `${#array_name[@]}`.
*   Example: `echo "Number of values or length of an array is: ${#my_array[*]}"`  

### Accessing Specific Ranges of Values
You can access a range of values from an array using `${array_name[start_index]:length}`.
*   Example: `echo "${my_array[2]:2:2}"` would start from index 2 and retrieve 2 values (30.5 and Hello) from the example array.
*   Example: `echo "${my_array[2]:2}"` would start from index 2 and retrieve all values after that (30.5 Hello Hey Buddy) from the example array.

### Updating Arrays (Adding New Values)
To add new values to an existing array, use `array_name+=(new_values)`.
*   Example: `my_array+=(New 30 40)` would append "New", 30, and 40 to `my_array`.
```bash
#!/bin/bash

#Arrays

myArray=(2 20 30.5 hello "hi buddy!")

echo "all array value ${myArray[*]}"

echo "values at 2nd index ${myArray[2]}"

echo "Array length ${#myArray[*]}"

echo "display value from 2 to 3 index ${myArray[*]:2:2}"

echo "display value from 2nd index ${myArray[*]:2}"

<<com 
updating new values in array
com

myArray+=(new 30 40)

echo "updated array is ${myArray[*]}"

```

### Key-Value Pair Arrays (Associative Arrays)
For storing data as key-value pairs, use **associative arrays**. These are declared with `declare -A`.
*   **Declaration**: `declare -A my_array`  
*   **Assignment**: `my_array=( [name]="Prashant" [age]=28 [city]="Paris" )`   
*   **Access**: Access values using the key: `${my_array[key]}`.
    *   Example: `echo "Name is ${my_array[name]}"`  
    *   This method is more readable than using numerical indices for complex data.
```bash
#!/bin/bash

declare -A myArray

myArray=([name]=shiva [gender]=M [place]=indore)

echo "name is ${myArray[name]}"
echo "place is ${myArray[place]}"
echo "${myArray[*]}"


```

---

## String Operations

String operations allow you to perform actions on string values stored in variables or retrieved from files.

*   **Getting String Length**: Use `${#variable_name}` to get the length of a string.
    *   Example: `my_variable="Hey Buddy How Are You"`
    *   `echo "Length of the my_var is ${#my_variable}"` (Output: 23)   
*   **Converting to Uppercase**: Use `${variable_name^^}`.
    *   Example: `echo "Uppercase: ${my_variable^^}"` (Output: HEY BUDDY HOW ARE YOU)  
*   **Converting to Lowercase**: Use `${variable_name,,}`.
    *   Example: `echo "Lowercase: ${my_variable,,}"` (Output: hey buddy how are you)  
*   **String Replacement**: Use `${variable_name/old_string/new_string}` to replace the first occurrence of a substring.
    *   Example: `echo "${my_variable/Buddy/Paul}"` (Output: Hey Paul How Are You)   
*   **Slicing Strings**: Extract a portion of a string using `${variable_name:start_index:length}`.
    *   Example: To extract "Buddy" from "Hey Buddy How Are You" (starting at index 4, length 5):
        `echo "After slice: ${my_variable:4:5}"` (Output: Buddy)   

```bash

#!/bin/bash

myVar="Hey Buddy, How are you?"

myVarLength=${#myVar}
echo "lenght of the myVar is $myVarLength"

echo "myVar Upper case is ------- ${myVar^^}"
echo "myVar Lower case is ------- ${myVar,,}"

#To replace a string
newVar=${myVar/Buddy/Shiva Friends}
echo "newVar is ------- $newVar"
echo "myVar is ------- $myVar"

#To slice a string
echo "After slice ------- ${newVar:4:12}"


# output is:

lenght of the myVar is 23
myVar Upper case is ------- HEY BUDDY, HOW ARE YOU?
myVar Lower case is ------- hey buddy, how are you?
newVar is ------- Hey Shiva Friends, How are you?
myVar is ------- Hey Buddy, How are you?
After slice ------- Shiva Friend
```
---

## User Interaction

User interaction allows scripts to take input from the user, making them more dynamic and versatile.

*   **Taking Input**: Use the `read` command to prompt the user for input and store it in a variable.
    *   Example: `read name` (The script will wait for user input and store it in the `name` variable)   
*   **Prompting the User**: Use `read -p "Prompt message"` to display a message to the user before waiting for input. This is better than using a separate `echo` command as it keeps the prompt and input on the same line.
    *   Example: `read -p "What is your name? " name`  

```bash
#!/bin/bash

echo "enter your name"
read name
echo "Hello, $name! how are you today?"

#we can also provide a message in the read command 
read -p "what is your name " name
echo "Hello, $name! how are you today?"

# output :
enter your name
shiva
Hello, shiva! how are you today?
what is your name rishu
Hello, rishu! how are you today?
```

---

## Arithmetic Operations

Arithmetic operations enable scripts to perform calculations with numbers.

*   **Using `let` command**: The `let` command can be used for basic arithmetic operations.
    *   Example:
        ```bash
        x=10
        y=2
        let multiply=$x*$y
        echo "Multiply: $multiply" # Output: 20
        let sum=$x+$y
        echo "Sum: $sum" # Output: 12
        ```   
*   **Using double parentheses `(( ))`**: Arithmetic operations can also be performed within double parentheses `(( ))`.
    *   Example:
        ```bash
        x=10
        y=2
        echo "Subtraction is $(($x-$y))" # Output: 8
        ```   
    *   When using `(( ))` directly in `echo`, prefix with `$` for evaluation: `echo $(($x-$y))`.

---

## Conditional Statements (If-Else)

Conditional statements allow scripts to make decisions based on whether a condition is met.

*   **Basic `if-else` syntax**:
    ```bash
    if [[ condition ]]; then
        # code if condition is true
    else
        # code if condition is false
    fi
    ``` 

    ```bash
    #!/bin/bash

    read -p "enter yaour marks:" marks

    if [[ $marks -gt 40 ]]
    then 
        echo "you are pass"
    else
        echo "you are fail"
    fi

    ```     
    *   Double square brackets `[[ ]]` are an enhanced version of single brackets and are recommended for better functionality.
    *   The `fi` keyword is used to close the `if` block.
*   **Comparison Operators**:
    *   `-gt`: Greater than (e.g., `[[ $marks -gt 40 ]]`)   
    *   `-eq`: Equal to
    *   `-ge`: Greater than or equal to (e.g., `[[ $marks -ge 80 ]]`)   
    *   `-lt`: Less than
    *   `-le`: Less than or equal to
    *   `-ne`: Not equal to
    *   For string comparison, use `==` for equality (e.g., `[[ "$country" == "India" ]]`).
*   **`elif` (multiple conditions)**: Use `elif` to add multiple conditions between `if` and `else`.
    *   Example:
        ```bash
        if [[ $marks -ge 80 ]]; then
            echo "First Division"
        elif [[ $marks -ge 60 ]]; then
            echo "Second Division"
        elif [[ $marks -ge 40 ]]; then
            echo "Third Division"
        else
            echo "You are Fail"
        fi
        ```   
*   **`case` statement**: Similar to `switch-case` in other programming languages, `case` is used for handling multiple conditions, especially when `elif` becomes too lengthy.
    *   Syntax:
        ```bash
        case $choice in
            A)
                # commands for choice A;;
            B)
                # commands for choice B;;
            *)
                # default commands for any other choice;;
        esac
        ```      
    *   Each option ends with `;;`.
    *   `*)` acts as a default case for any other input.
    *   The `case` block is closed with `esac` (case spelled backward).
    *   Multiple commands can be executed for a single option by placing them on new lines before `;;`.
    
    *   Example:
        ```bash
        #!/bin/bash
        echo "Provide an option"
        echo "a for print date"
        echo "b for list of script"
        echo "c to check current location"

        read choice

        case $choice in
            a)
                echo "current date is: $(date)"
                ;;
            b)
                echo "list of script is $(ls)"
                ;;
            c)
                echo "current directory is $(pwd)"
                ;;
            *)echo "please provide a valid value";;
        esac
        ```


---

## Logical Operators

Logical operators combine multiple conditions in `if` statements.

*   **`AND` operator (`&&`)**: Both conditions must be true for the overall condition to be true.
    *   Example: `if [[ $age -ge 18 && "$country" == "India" ]]; then echo "You can vote"; else echo "You can't vote"; fi`   

* Example

```bash
#!/bin/bash

read -p "Input your age : " age
read -p "Input the country : " country

if [[ $age -gt 18 ]] && [[ $country == "india" ]]
then
    echo "You can vote"
else
    echo "You can't vote "
fi


Output:

Input your age : 19
Input the country : india
You can vote

```

*   **`OR` operator (`||`)**: At least one condition must be true for the overall condition to be true.
    *   Example: `if [[ $age -ge 18 || "$country" == "India" ]]; then echo "You can vote"; else echo "You can't vote"; fi`   
*   **Ternary Operation (Short Form)**: A concise way to write an `if-else` condition in a single line.
    *   Syntax: `[[ condition ]] && command_if_true || command_if_false`
    *   Example: `[[ $age -ge 18 ]] && echo "Adult" || echo "Minor"`   

* Example

```bash
#!/bin/bash

age=15

[[ $age -gt 18 ]] && echo "You are adult" || echo "You are minor"

Output:

You are minor

```


---

## Loops

Loops are used to execute a particular command or block of code repetitively.

### `for` loop
The `for` loop iterates over a list of items or a range of numbers.
*   **Basic Syntax (Iterating over numbers/strings)**:
    ```bash
    #!/bin/bash

    for i in 1 2 3 4 5 6 7 8 9 10
    do
        echo "Number is $i"
    done

    for name in Raju Sham Baburao
    do 
        echo "Name is $name"
    done

    for j in {1..5}
    do
        echo "Number is $j"
    done

    output :

    Number is 1
    Number is 2
    Number is 3
    Number is 4
    Number is 5
    Number is 6
    Number is 7
    Number is 8
    Number is 9
    Number is 10
    Name is Raju
    Name is Sham
    Name is Baburao
    Number is 1
    Number is 2
    Number is 3
    Number is 4
    Number is 5

    ```   
    *   `i` is a variable that takes each value in the list sequentially.
    *   `do` marks the beginning of the loop's code block, and `done` marks the end.
    *   Can also iterate over strings: `for name in Raju Shyam Baburao; do echo "Name is $name"; done`   
*   **Using Ranges**: For a sequence of numbers, use curly braces with double dots: `{start..end}`.
    *   Example: `for i in {1..5}; do echo "Number is $i"; done`  
*   **Iterating over File Content**: Read each line of a file and process it within a `for` loop.
    *   Example:
        ```bash
        #!/bin/bash

        # Getting values from a file neme.txt

        FILE="/home/ubuntu1/myscripts/names.txt"

        for name in $(cat $FILE)
        do
            echo "Name is $name"
        done


        output:
        Name is Raju
        Name is ajay
        Name is badmass
        Name is Sham
        Name is Baburao
        Name is Paul
        Name is Alex

        ```   
    *   This is useful for processing lists of items (e.g., server names, user lists) stored in a file.
*   **Iterating over Array Elements**: Process each element of an array using a `for` loop and array indexing.
    *   Example:
        ```bash
        #!/bin/bash

        myArray=(1 2 3 hello hi)
        length=${#myArray[*]}

        for((i=0;i<length;i++))
        do 
            echo "Value of array is ${myArray[$i]}"
        done

        output:
        Value of array is 1
        Value of array is 2
        Value of array is 3
        Value of array is hello
        Value of array is hi

        ```     
    *   Note the double parentheses `(( ))` for arithmetic operations in the loop condition.

### `while` loop
The `while` loop continues to execute as long as its given condition remains true.
*   **Syntax**:
    ```bash
    while [[ condition ]]; do
        # code to execute
        # increment/decrement counter to eventually make condition false
    done
    ```     
*   **Example (Counting)**:
    ```bash
    count=0
    num=10
    while [[ $count -le $num ]]; do
        echo "Value of count variable is $count"
        ((count++)) # Increment count
    done
    ```    
*   **Reading Content from a File**: Read a file line by line using `while read`.
    *   Example:
        ```bash
        while read my_var; do
            echo "Value from file is $my_var"
        done < names.txt
        ```   
*   **Reading Content from a CSV File**: Use `IFS` (Internal Field Separator) to specify the delimiter for CSV files, typically a comma.
    *   Example:
        ```bash
        while IFS="," read id name age; do
            echo "ID is $id"
            echo "Name is $name"
            echo "Age is $age"
        done < test.csv
        ```    
    *   To skip the header row, pipe the `awk` command before the `while` loop: `awk 'NR!=1' test.csv | while IFS="," read id name age; do... done`   

### `until` loop
The `until` loop is the opposite of `while`; it executes as long as its condition is false, and stops when the condition becomes true.
*   **Syntax**:
    ```bash
    until [[ condition ]]; do
        # code to execute
    done
    ```
*   **Example (Countdown)**:
    ```bash
    a=10
    until [[ $a -eq 1 ]]; do
        echo "Value of a is $a"
        ((a--)) # Decrement a
    done
    ```    

### Infinite Loops
Infinite loops run continuously, useful for constant monitoring or background tasks.
*   **Using `while true`**:
    ```bash
    while true; do
        echo "Hi Buddy"
        sleep 2s # Pause for 2 seconds
    done
    ```   
*   **Using `for ((;;))`**:
    ```bash
    for ((;;)); do
        echo "Hi Buddy"
        sleep 2s
    done
    ```   
*   To stop an infinite loop, press `Ctrl + C`.

---

## Functions

**Functions** are blocks of code (a group of commands) that can be defined once and reused multiple times within a script, reducing code duplication and improving readability.

### How to Make Functions
There are two ways to define a function:
1.  **Using the `function` keyword**:
    ```bash
    function my_function {
        # code here
    }
    ```   
2.  **Without the `function` keyword (using parentheses)**:
    ```bash
    my_function() {
        # code here
    }
    ```   

### How to Call Functions
To call a function, simply use its name.
*   Example: `welcome_note` (if `welcome_note` is the function name)  

### Arguments in Functions
Functions can accept **arguments** (values) when called, making them dynamic.
*   **Passing Arguments**: Provide values after the function name when calling it, e.g., `welcome_note "Raju" 20`.
*   **Accessing Arguments**: Inside the function, arguments are accessed using `$1` for the first argument, `$2` for the second, and so on.
    *   Example:
        ```bash
        welcome_note() {
            echo "Welcome $1"
            echo "Age is $2"
        }
        welcome_note "Raju" 20
        # Output:
        # Welcome Raju
        # Age is 20
        ```   

---

## Argument Passing in Scripts

Arguments can also be passed to the script itself when it is executed, allowing the script to use these values during runtime.

*   **Accessing Individual Arguments**: Use `$1`, `$2`, etc., to access arguments passed to the script.
    *   Example: `bash script.sh arg1 arg2`
    *   Inside `script.sh`: `echo "First argument is $1"`  
*   **Accessing All Arguments**: Use `$@` to get all arguments as separate strings, or `$*` to get all arguments as a single string.
    *   Example: `echo "All the arguments are: $@" `  
*   **Getting Number of Arguments**: Use `$` to get the total count of arguments passed to the script.
    *   Example: `echo "Number of arguments are: $#"`  
*   **Iterating through Arguments with `for` loop**:
    ```bash
    for file_name in "$@"; do
        echo "Copy file $file_name"
    done
    ```    
    *   This is useful for processing multiple files or items provided as arguments at runtime.

### Shifting of Arguments
The `shift` command is used to discard the first argument and shift the remaining arguments to the left (e.g., `$2` becomes `$1`, `$3` becomes `$2`, etc.). This is useful when the first argument has a specific purpose (like a username), and the rest of the arguments need to be treated as a single entity (like a comment).
*   Example:
    ```bash
    user_name=$1
    shift # Shifts $1 out, $2 becomes $1, etc.
    comment="$@" # Now $@ contains all arguments after the first
    echo "User Name is $user_name"
    echo "Description is $comment"
    ```     

---

## Useful Concepts

### `break` and `continue`
These keywords are used within loops to control their execution flow.
*   **`break`**: Stops the loop entirely when a certain condition is met.
    *   Example:
        ```bash
        for i in {1..10}; do
            if [[ $i -eq 6 ]]; then
                echo "6 is found"
                break
            fi
            echo "Number is $i"
        done
        # Output: 1 2 3 4 5 6 is found (loop stops after 6)
        ```    
*   **`continue`**: Skips the current iteration of the loop and proceeds to the next iteration when a condition is met.
    *   Example (printing odd numbers):
        ```bash
        for i in {1..10}; do
            r=$((i % 2))
            if [[ $r -eq 0 ]]; then
                continue # Skip if even
            fi
            echo "$i"
        done
        # Output: 1 3 5 7 9
        ```     

### `sleep` command
The `sleep` command pauses the execution of a script for a specified duration.
*   Syntax: `sleep [time]` (e.g., `sleep 1s` for 1 second, `sleep 1m` for 1 minute).

### `exit` command
The `exit` command stops the entire script at a specific point, often used for error handling or when a critical condition is not met.
*   Example: `exit 1` (exits with a non-zero status, indicating failure).

### Exit Status (`$?`)
The exit status variable `$?` provides the status of the previously executed command or script.
*   `0`: Indicates successful execution.
*   Any non-zero value (e.g., `1`): Indicates an unsuccessful or failed execution.
*   This is crucial for checking command success before proceeding with dependent tasks.

### `basename`
The `basename` command extracts only the file name from a given path, stripping away directory information.
*   Example: `basename /home/paul/my_scripts/test.txt` (Output: `test.txt`)  

### `dirname`
The `dirname` command extracts only the directory path from a given file path, stripping away the file name.
*   Example: `dirname /home/paul/my_scripts/test.txt` (Output: `/home/paul/my_scripts`)  

### `realpath`
The `realpath` command provides the absolute (full) path of a file or directory, resolving any symbolic links.
*   Example: `realpath test.csv` (Output: `/home/paul/my_scripts/test.csv`)  
*   It can also provide the full path for non-existent files or random strings, showing where they would be if created in the current location.

### Check if File/Directory Exists
You can check for the existence of files or directories using conditional operators within `if` statements.
*   **Check if directory exists**: `if [[ -d "folder_name" ]]; then... fi`  
*   **Check if file exists**: `if [[ -f "file_name" ]]; then... fi`  
*   **Check if file does NOT exist**: `if [[! -f "file_name" ]]; then... fi` (using `!` for negation)  
    *   This is useful for creating a file if it doesn't exist: `if [[! -f "file.txt" ]]; then touch file.txt; fi`  

### Bash Variables
Bash provides several pre-defined variables that are useful in scripts.
*   **`$RANDOM`**: Generates a random integer between 0 and 32767 each time it's accessed.
    *   Useful for generating random passwords or numbers for games (e.g., dice roll: `echo $((RANDOM % 6 + 1))` to get a number between 1 and 6).
*   **`$UID`**: Provides the User ID (UID) of the currently logged-in user.
    *   The UID for the `root` user is always `0`.
    *   Useful for checking if a script is being executed by the `root` user, especially for sensitive administrative tasks (e.g., user creation).
    *   Example: `if [[ $UID -eq 0 ]]; then echo "User is Root"; else echo "User is not Root"; fi`   

### Redirection
Redirection allows you to control where the output of a command goes, instead of just printing to the terminal.
*   **Redirect to a file (overwrite)**: Use `>` to send command output to a file. If the file exists, its content will be overwritten.
    *   Example: `ls > all_files.txt` (lists files and writes them to `all_files.txt`, overwriting previous content).
*   **Redirect to a file (append)**: Use `>>` to append command output to an existing file without overwriting its content.
    *   Example: `date >> all_files.txt` (appends the current date to `all_files.txt`).
*   **Redirect to `/dev/null`**: Use `> /dev/null` to discard command output completely, preventing it from being printed to the terminal or written to a file.
    *   Example: `ping -c 1 google.com > /dev/null` (executes ping but shows no output).
    *   This is useful for suppressing unnecessary output from commands within scripts.
*   **Redirecting errors**: Use `2>` to redirect standard error (stderr) to a file. `&>` redirects both standard output (stdout) and standard error to a file.

### Running Script in Background
Scripts can be run in the background, freeing up the terminal for other tasks and ensuring the script continues to run even if the terminal is closed.
*   **Using `nohup` and `&`**:
    *   `nohup`: Prevents the script from stopping when the terminal session ends.
    *   `&`: Runs the script in the background.
    *   Example: `nohup./my_script.sh &`  
    *   The output of the script will be redirected to a file named `nohup.out` by default if not specified otherwise.

### Logging
Logging is essential for monitoring script execution, especially for automated tasks.
*   **Custom Log Files**: Redirect script output to a custom log file using `>` or `>>` for later review.
*   **`logger` command**: The `logger` command sends messages to the system's logging facility, typically stored in `/var/log/messages` (requires root/sudo access).
    *   Example: `logger "This is a log from $0"` (where `$0` is the script's name).

### Debugging
Debugging helps understand script execution flow and identify issues.
*   **`set -x`**: Enables debug mode, printing each command and its arguments as they are executed, prefixed with `+`.
    *   Example: Add `set -x` at the beginning of your script.
*   **`set -e`**: Exits the script immediately if any command fails (returns a non-zero exit status).
    *   Example: Add `set -e` at the beginning of your script.

---

## Automation

Automation involves scheduling scripts to run automatically at specific times or intervals.

### `at` command (One-Time Scheduling)
The `at` command schedules a script or command to run only once at a specified future time.
*   **Schedule a job**: `at [time]` (e.g., `at 2:58 AM`, `at 31 July 2023 23:00`). After entering the `at` command, type the command(s) to be executed, then press `Ctrl + D` to save and exit.
*   **List scheduled jobs**: `atq`.
*   **Remove a scheduled job**: `atrm [job_id]` (get `job_id` from `atq`).

### `crontab` (Repetitive Scheduling)
The `crontab` command is used to schedule repetitive tasks (cron jobs) that run at regular intervals (e.g., daily, weekly, hourly).
*   **List cron jobs**: `crontab -l`.
*   **Edit cron jobs**: `crontab -e` (opens the cron table in a text editor like `vi`).
*   **Cron Job Format**: Each line in the crontab represents a job and follows a specific format of five time fields followed by the command to execute.
    ```
    minute hour day_of_month month day_of_week command_to_execute
    ```
    *   `*`: Represents "every" (e.g., `*` in minute field means every minute).
    *   Example: `5 1 * * * /home/paul/archive_project.sh` (runs `archive_project.sh` at 1:05 AM every day).
    *   Tools like `crontab.guru` can help generate cron expressions.

---

## Projects

### 1. Monitoring Free RAM Space
This script monitors the available RAM and alerts if it falls below a specified threshold.
*   **Command to get free RAM (MB)**: `free -m | awk '/^Mem:/ {print $4}'`.
*   **Script Logic**:
    1.  Get current free RAM and store it in a variable (e.g., `free_space`).
    2.  Define a `threshold` (e.g., 500 MB).
    3.  Use an `if` condition to check if `free_space` is less than `threshold`.
    4.  Print a "Warning" message if low, otherwise "Sufficient".

### 2. Monitoring Free Disk Space and Sending Email Alert
This script monitors disk usage for a specific file system and sends an email alert if usage exceeds a threshold.
*   **Command to get disk usage percentage**: `df -h | egrep -v 'Filesystem|tmpfs' | grep '/boot' | awk '{print $5}' | sed 's/%//g'`.
*   **Script Logic**:
    1.  Get the disk utilization percentage for a specific file system (e.g., `/boot`) and store it in a variable (e.g., `fs_utilization`).
    2.  Define a `threshold` (e.g., 80%).
    3.  Use an `if` condition to check if `fs_utilization` is greater than or equal to `threshold`.
    4.  If usage is high, print a "Warning" message.
    5.  **Send Email Alert**: Use the `mail` command (requires Postfix setup) to send an email.
        *   Example: `echo "Warning: Disk space is low ($fs_utilization%)" | mail -s "Disk Space Alert" recipient@example.com`.
    6.  This script can be scheduled with `crontab` to run periodically and send automated alerts.

### 3. Archiving Old Logs/Large Files
This project compresses and moves old or large files to an archive folder to free up disk space.
*   **Requirements**:
    *   Find files larger than a given size (e.g., 20MB) or older than a given number of days (e.g., 10 days) in a specified directory.
    *   Compress these files.
    *   Move compressed files to an `archive` folder within the same directory (create if not present).
*   **Purpose**: Prevents disk space from filling up due to continuously generated logs or large files, ensuring server stability and providing a backup of old data.
*   **Steps Involved**:
    1.  **Define Variables**: Store the base directory path, age in days, and size threshold in variables.
    2.  **Check Directory Existence**: Use `if [[! -d "$base_dir" ]]` to verify if the target directory exists. If not, print an error and `exit 1`.
    3.  **Create Archive Folder**: Use `if [[! -d "$base_dir/archive" ]]` to check if the `archive` folder exists. If not, create it using `mkdir -p "$base_dir/archive"`.
    4.  **Find and Process Files**:
        *   Use a `for` loop with the `find` command to get a list of files matching the criteria (e.g., `find "$base_dir" -maxdepth 1 -type f -size +20M`).
        *   `find`: Searches for files.
        *   `-maxdepth 1`: Limits search to the current directory only.
        *   `-type f`: Specifies file type as regular files.
        *   `-size +20M`: Finds files larger than 20MB. (For older files, use `-mtime +10` for files older than 10 days).
        *   Inside the loop, for each found file (`$i`):
            *   **Compress**: Use `gzip "$i"` to compress the file. The compressed file will have a `.gz` extension (e.g., `file.log.gz`).
            *   **Error Handling**: Check the `gzip` command's exit status. If it fails, `exit 1`.
            *   **Move**: Use `mv "$i.gz" "$base_dir/archive"` to move the compressed file to the `archive` folder.
            *   **Logging**: Add `echo` statements to log the archiving process (e.g., `echo "Archiving $i.gz to $base_dir/archive"` ).
    5.  **Automate with Cron Job**: Schedule the script to run daily using `crontab` to ensure continuous monitoring and archiving.

### 4. Creating a Local User
This project automates the creation of a local user account on a Linux server.
*   **Requirements**:
    *   Script must be executed with **root user privileges**; otherwise, it should exit with an error message.
    *   The first argument provided to the script should be the **username**.
    *   Any subsequent arguments should be treated as **comments** for the user account.
    *   An **auto-generated password** should be created and set for the new user.
    *   Upon successful execution, display the **username, generated password, and hostname** where the user was created.
    *   Force the user to change their password on the **first login**.
    *   Include **error handling** for user creation and password setting commands.
*   **Steps Involved**:
    1.  **Check Root Privilege**: Use `if [[ $UID -ne 0 ]]` to check if the executing user is root. If not, print an error and `exit 1`.
    2.  **Check for Username Argument**: Use `if [[ $# -lt 1 ]]` to ensure at least one argument (the username) is provided. If not, print usage instructions and `exit 1`.
    3.  **Store Username**: Assign the first argument to a `user_name` variable: `user_name=$1`.
    4.  **Handle Comments**: Use `shift` to remove the username from the arguments, then store the remaining arguments as a `comment` variable: `comment="$@"`.
    5.  **Generate Password**: Create a complex password using `date` command with nanosecond precision: `password=$(date +%s%N)`.
    6.  **Create User**: Use the `useradd` command to create the user with the comment and home directory: `useradd -c "$comment" -m "$user_name"`.
    7.  **Check User Creation Status**: Verify `useradd`'s exit status. If it's not `0`, print an error and `exit 1`.
    8.  **Set Password**: Pipe the generated password to the `passwd` command: `echo "$password" | passwd --stdin "$user_name"`.
    9.  **Force Password Change**: Use `chage -e 0 "$user_name"` to force the user to change their password on first login.
    10. **Display Information**: Print the created username, generated password, and the hostname using `echo` and `hostname` command.