; ModuleID = 'final_tests//recursion'
source_filename = "final_tests//recursion"
target triple = "x86_64-pc-linux-gnu"

declare i32 @input()

declare void @output(i32)

define i32 @fact(i32 %n) {
entry:
  %n1 = alloca i32, align 4
  store i32 %n, ptr %n1, align 4
  %n2 = load i32, ptr %n1, align 4
  %0 = icmp sle i32 %n2, 1
  %1 = zext i1 %0 to i32
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %then, label %postIf

then:                                             ; preds = %entry
  ret i32 1

postIf:                                           ; preds = %afterRet, %entry
  %n3 = load i32, ptr %n1, align 4
  %n4 = load i32, ptr %n1, align 4
  %3 = sub i32 %n4, 1
  %4 = call i32 @fact(i32 %3)
  %5 = mul i32 %n3, %4
  ret i32 %5

afterRet:                                         ; No predecessors!
  br label %postIf

afterRet5:                                        ; No predecessors!
  ret i32 0
}

define i32 @fib(i32 %n) {
entry:
  %n1 = alloca i32, align 4
  store i32 %n, ptr %n1, align 4
  %n2 = load i32, ptr %n1, align 4
  %0 = icmp slt i32 %n2, 2
  %1 = zext i1 %0 to i32
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %then, label %postIf

then:                                             ; preds = %entry
  %n3 = load i32, ptr %n1, align 4
  ret i32 %n3

postIf:                                           ; preds = %afterRet, %entry
  %n4 = load i32, ptr %n1, align 4
  %3 = sub i32 %n4, 1
  %4 = call i32 @fib(i32 %3)
  %n5 = load i32, ptr %n1, align 4
  %5 = sub i32 %n5, 2
  %6 = call i32 @fib(i32 %5)
  %7 = add i32 %4, %6
  ret i32 %7

afterRet:                                         ; No predecessors!
  br label %postIf

afterRet6:                                        ; No predecessors!
  ret i32 0
}

define i32 @gcd(i32 %u, i32 %v) {
entry:
  %u1 = alloca i32, align 4
  store i32 %u, ptr %u1, align 4
  %v2 = alloca i32, align 4
  store i32 %v, ptr %v2, align 4
  %v3 = load i32, ptr %v2, align 4
  %0 = icmp eq i32 %v3, 0
  %1 = zext i1 %0 to i32
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %then, label %else

then:                                             ; preds = %entry
  %u4 = load i32, ptr %u1, align 4
  ret i32 %u4

else:                                             ; preds = %entry
  %v5 = load i32, ptr %v2, align 4
  %u6 = load i32, ptr %u1, align 4
  %u7 = load i32, ptr %u1, align 4
  %v8 = load i32, ptr %v2, align 4
  %3 = sdiv i32 %u7, %v8
  %v9 = load i32, ptr %v2, align 4
  %4 = mul i32 %3, %v9
  %5 = sub i32 %u6, %4
  %6 = call i32 @gcd(i32 %v5, i32 %5)
  ret i32 %6

postIf:                                           ; preds = %afterRet10, %afterRet
  ret i32 0

afterRet:                                         ; No predecessors!
  br label %postIf

afterRet10:                                       ; No predecessors!
  br label %postIf
}

define i32 @main() {
entry:
  %0 = call i32 @fact(i32 5)
  call void @output(i32 %0)
  %1 = call i32 @fib(i32 10)
  call void @output(i32 %1)
  %2 = call i32 @gcd(i32 48, i32 18)
  call void @output(i32 %2)
  ret i32 0

afterRet:                                         ; No predecessors!
  ret i32 0
}
