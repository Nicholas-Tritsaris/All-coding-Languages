Module HelloWorld
    Sub Main()
        Console.WriteLine("Hello, World!")
    End Sub
End Module

' Variables
Dim name As String = "VB.NET"
Dim number As Integer = 42

' Functions
Function Add(a As Integer, b As Integer) As Integer
    Return a + b
End Function

' Classes
Public Class Person
    Public Property Name As String
    Public Property Age As Integer
    
    Public Sub Display()
        Console.WriteLine(Name & " is " & Age)
    End Sub
End Class

' Loops
For i = 1 To 10
    Console.WriteLine(i)
Next

' LINQ
Dim numbers As Integer() = {1, 2, 3, 4, 5}
Dim evens = From n In numbers Where n Mod 2 = 0