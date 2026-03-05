#Day1(1)
name = "Rahul"
age= 20
height= 167.64 #In cm's
print(name)
print(age)
print(height)
print(type(name))
print(type(age))
print(type(height))

#Day1(2)
print("Enter Number1")
num1=input()
print("Enter Number2")
num2=input()
num1=int(num1)
num2=int(num2)
num3=num1+num2
print(num3)
print(type(num3))
        
#Day1(3)
age=input()
age=int(age)
if(age>=18):{
    print("He is eligible to vote")
}
else:{
    print("Not eligible to Vote")
}

#Day2(1)
for x in range(10):
    print(x)
    if(x%2==0):{
        print("Even Number")
    }
    else:{
        print("Odd Number")
    }

#Day2(2)
mylist=[5,4,3,2,1]
mylist=sorted(mylist)
mylist1=[]
for x in range(1,5,1):
    mylist1.append(mylist[x])
for x in mylist1:
    print(x)

#Day2(3)
mytuple=("Rahul","Arya","Nithin","Dinesh")
print(mytuple[0])
print(mytuple[3])

#Day3(1)
def add(x,y):
    z=x+y
    return z
x=input()
x=int(x)
y=input()
y=int(y)
z=add(x,y)
print(z)

#Day3(2)
def greetingmsg(name="Guest"):
    print(name)
name="Rahul"
greetingmsg(name)
greetingmsg()

#Day3(3)
x=lambda a:a*a
print(x(2))

#Day3(4)
with open("demo.txt","w") as f:
    f.write("Hello This is rahul")
    f.close()
with open("demo.txt","r") as f:
    print(f.read())
    f.close()