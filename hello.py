#!/usr/bin/env python3
"""
A simple Hello World program in Python.
"""

def greet(name: str = "World") -> str:
    """Return a greeting message.
    
    Args:
        name: The name to greet. Defaults to "World".
        
    Returns:
        A greeting string.
    """
    return f"Hello, {name}!"


def main():
    """Main function to run the program."""
    print(greet())
    print(greet("Python Developer"))


if __name__ == "__main__":
    main() 