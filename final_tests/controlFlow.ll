; ModuleID = 'final_tests//controlFlow'
source_filename = "final_tests//controlFlow"
target triple = "x86_64-pc-linux-gnu"

declare i32 @input()

declare void @output(i32)

define i32 @mod(i32 %a, i32 %b) {
entry:
  %a1 = alloca i32, align 4
  store i32 %a, ptr %a1, align 4
  %b2 = alloca i32, align 4
  store i32 %b, ptr %b2, align 4
  %a3 = load i32, ptr %a1, align 4
  %a4 = load i32, ptr %a1, align 4
  %b5 = load i32, ptr %b2, align 4
  %0 = sdiv i32 %a4, %b5
  %b6 = load i32, ptr %b2, align 4
  %1 = mul i32 %0, %b6
  %2 = sub i32 %a3, %1
  ret i32 %2

afterRet:                                         ; No predecessors!
  ret i32 0
}

define i32 @collatz(i32 %n) {
entry:
  %steps = alloca i32, align 4
  %n1 = alloca i32, align 4
  store i32 %n, ptr %n1, align 4
  store i32 0, ptr %steps, align 4
  br label %condition

condition:                                        ; preds = %postIf, %entry
  %n2 = load i32, ptr %n1, align 4
  %0 = icmp ne i32 %n2, 1
  %1 = zext i1 %0 to i32
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %body, label %postWhile

body:                                             ; preds = %condition
  %n3 = load i32, ptr %n1, align 4
  %3 = call i32 @mod(i32 %n3, i32 2)
  %4 = icmp eq i32 %3, 0
  %5 = zext i1 %4 to i32
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %then, label %else

postWhile:                                        ; preds = %condition
  %steps7 = load i32, ptr %steps, align 4
  ret i32 %steps7

then:                                             ; preds = %body
  %n4 = load i32, ptr %n1, align 4
  %7 = sdiv i32 %n4, 2
  store i32 %7, ptr %n1, align 4
  br label %postIf

else:                                             ; preds = %body
  %n5 = load i32, ptr %n1, align 4
  %8 = mul i32 3, %n5
  %9 = add i32 %8, 1
  store i32 %9, ptr %n1, align 4
  br label %postIf

postIf:                                           ; preds = %else, %then
  %steps6 = load i32, ptr %steps, align 4
  %10 = add i32 %steps6, 1
  store i32 %10, ptr %steps, align 4
  br label %condition

afterRet:                                         ; No predecessors!
  ret i32 0
}

define i32 @isPrime(i32 %n) {
entry:
  %d = alloca i32, align 4
  %n1 = alloca i32, align 4
  store i32 %n, ptr %n1, align 4
  %n2 = load i32, ptr %n1, align 4
  %0 = icmp slt i32 %n2, 2
  %1 = zext i1 %0 to i32
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %then, label %postIf

then:                                             ; preds = %entry
  ret i32 0

postIf:                                           ; preds = %afterRet, %entry
  store i32 2, ptr %d, align 4
  br label %condition

afterRet:                                         ; No predecessors!
  br label %postIf

condition:                                        ; preds = %postIf9, %postIf
  %d3 = load i32, ptr %d, align 4
  %d4 = load i32, ptr %d, align 4
  %3 = mul i32 %d3, %d4
  %n5 = load i32, ptr %n1, align 4
  %4 = icmp sle i32 %3, %n5
  %5 = zext i1 %4 to i32
  %6 = icmp ne i32 %5, 0
  br i1 %6, label %body, label %postWhile

body:                                             ; preds = %condition
  %n6 = load i32, ptr %n1, align 4
  %d7 = load i32, ptr %d, align 4
  %7 = call i32 @mod(i32 %n6, i32 %d7)
  %8 = icmp eq i32 %7, 0
  %9 = zext i1 %8 to i32
  %10 = icmp ne i32 %9, 0
  br i1 %10, label %then8, label %postIf9

postWhile:                                        ; preds = %condition
  ret i32 1

then8:                                            ; preds = %body
  ret i32 0

postIf9:                                          ; preds = %afterRet10, %body
  %d11 = load i32, ptr %d, align 4
  %11 = add i32 %d11, 1
  store i32 %11, ptr %d, align 4
  br label %condition

afterRet10:                                       ; No predecessors!
  br label %postIf9

afterRet12:                                       ; No predecessors!
  ret i32 0
}

define i32 @main() {
entry:
  %y = alloca i32, align 4
  %x = alloca i32, align 4
  %count = alloca i32, align 4
  %i = alloca i32, align 4
  %0 = call i32 @collatz(i32 27)
  call void @output(i32 %0)
  store i32 0, ptr %count, align 4
  store i32 0, ptr %i, align 4
  br label %condition

condition:                                        ; preds = %body, %entry
  %i1 = load i32, ptr %i, align 4
  %1 = icmp slt i32 %i1, 50
  %2 = zext i1 %1 to i32
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %body, label %postWhile

body:                                             ; preds = %condition
  %count2 = load i32, ptr %count, align 4
  %i3 = load i32, ptr %i, align 4
  %4 = call i32 @isPrime(i32 %i3)
  %5 = add i32 %count2, %4
  store i32 %5, ptr %count, align 4
  %i4 = load i32, ptr %i, align 4
  %6 = add i32 %i4, 1
  store i32 %6, ptr %i, align 4
  br label %condition

postWhile:                                        ; preds = %condition
  %count5 = load i32, ptr %count, align 4
  call void @output(i32 %count5)
  store i32 5, ptr %y, align 4
  store i32 5, ptr %x, align 4
  %x6 = load i32, ptr %x, align 4
  %y7 = load i32, ptr %y, align 4
  %7 = add i32 %x6, %y7
  call void @output(i32 %7)
  call void @output(i32 2)
  ret i32 0

afterRet:                                         ; No predecessors!
  ret i32 0
}
