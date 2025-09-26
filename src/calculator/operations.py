# operations.py

# Add two numbers
def add (a, b):
    return a + b

# Subtract two numbers
def subtract (a, b):
    return a - b

# Multiply two numbers
def multiply (a, b):
    return a * b

# Divide two numbers
def divide (a, b):
    if b == 0:
        # Handle division by zero
        raise ValueError("Cannot divide by zero")
    return a / b