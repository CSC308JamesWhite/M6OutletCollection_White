import UIKit

print() //Built in function

/*
 func name(parameters) -> ReturnType{   //function header
    statements  //funciton body
 }
 
 functionName(parameters)   //call function
 */

//1. Define a function that print "Hello"
func sayHello(){
    print("Hello World")
}
sayHello()

//2. Get name from parameter
func greet(name: String){   //formal parameter
    print("Hello \(name)")
}
greet(name: "John")

//3. Function that takes two integers and print the sum
func sum(a: Int, b: Int){
     print(a + b)
}
sum(a: 12, b: 42)


// M6 Challenge Tasks
func greet2(name: String){
    print("Hello, \(name)")
}
greet2(name: "Ada")

func max2(a: Int, b: Int){
    if a > b{
        print(a)
    }else{
        print(b)
    }
}


func firstChar(s: String){
    print("First character is: \(s.first!)")
}
firstChar(s: "Banana")

func safeDivide(dividend: Int, divisor: Int){
    if divisor == 0{
        print("Error: Division by zero")
    }else{
        print("(\(dividend) / \(divisor)) = \(dividend / divisor)")
    }
}
safeDivide(dividend: 10, divisor: 2)
safeDivide(dividend: 10, divisor: 0)
