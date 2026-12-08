; ModuleID = 'final_tests//arraySort'
source_filename = "final_tests//arraySort"
target triple = "x86_64-pc-linux-gnu"

@data = global [8 x i32] undef

declare i32 @input()

declare void @output(i32)

define i32 @minloc(ptr %a, i32 %low, i32 %high) {
entry:
  %k = alloca i32, align 4
  %x = alloca i32, align 4
  %i = alloca i32, align 4
  %low1 = alloca i32, align 4
  store i32 %low, ptr %low1, align 4
  %high2 = alloca i32, align 4
  store i32 %high, ptr %high2, align 4
  %low3 = load i32, ptr %low1, align 4
  store i32 %low3, ptr %k, align 4
  %low4 = load i32, ptr %low1, align 4
  %0 = getelementptr i32, ptr %a, i32 %low4
  %a5 = load i32, ptr %0, align 4
  store i32 %a5, ptr %x, align 4
  %low6 = load i32, ptr %low1, align 4
  %1 = add i32 %low6, 1
  store i32 %1, ptr %i, align 4
  br label %condition

condition:                                        ; preds = %postIf, %entry
  %i7 = load i32, ptr %i, align 4
  %high8 = load i32, ptr %high2, align 4
  %2 = icmp slt i32 %i7, %high8
  %3 = zext i1 %2 to i32
  %4 = icmp ne i32 %3, 0
  br i1 %4, label %body, label %postWhile

body:                                             ; preds = %condition
  %i9 = load i32, ptr %i, align 4
  %5 = getelementptr i32, ptr %a, i32 %i9
  %a10 = load i32, ptr %5, align 4
  %x11 = load i32, ptr %x, align 4
  %6 = icmp slt i32 %a10, %x11
  %7 = zext i1 %6 to i32
  %8 = icmp ne i32 %7, 0
  br i1 %8, label %then, label %postIf

postWhile:                                        ; preds = %condition
  %k16 = load i32, ptr %k, align 4
  ret i32 %k16

then:                                             ; preds = %body
  %i12 = load i32, ptr %i, align 4
  %9 = getelementptr i32, ptr %a, i32 %i12
  %a13 = load i32, ptr %9, align 4
  store i32 %a13, ptr %x, align 4
  %i14 = load i32, ptr %i, align 4
  store i32 %i14, ptr %k, align 4
  br label %postIf

postIf:                                           ; preds = %then, %body
  %i15 = load i32, ptr %i, align 4
  %10 = add i32 %i15, 1
  store i32 %10, ptr %i, align 4
  br label %condition

afterRet:                                         ; No predecessors!
  ret i32 0
}

define void @sort(ptr %a, i32 %low, i32 %high) {
entry:
  %t = alloca i32, align 4
  %k = alloca i32, align 4
  %i = alloca i32, align 4
  %low1 = alloca i32, align 4
  store i32 %low, ptr %low1, align 4
  %high2 = alloca i32, align 4
  store i32 %high, ptr %high2, align 4
  %low3 = load i32, ptr %low1, align 4
  store i32 %low3, ptr %i, align 4
  br label %condition

condition:                                        ; preds = %body, %entry
  %i4 = load i32, ptr %i, align 4
  %high5 = load i32, ptr %high2, align 4
  %0 = sub i32 %high5, 1
  %1 = icmp slt i32 %i4, %0
  %2 = zext i1 %1 to i32
  %3 = icmp ne i32 %2, 0
  br i1 %3, label %body, label %postWhile

body:                                             ; preds = %condition
  %i6 = load i32, ptr %i, align 4
  %high7 = load i32, ptr %high2, align 4
  %4 = call i32 @minloc(ptr %a, i32 %i6, i32 %high7)
  store i32 %4, ptr %k, align 4
  %k8 = load i32, ptr %k, align 4
  %5 = getelementptr i32, ptr %a, i32 %k8
  %a9 = load i32, ptr %5, align 4
  store i32 %a9, ptr %t, align 4
  %i10 = load i32, ptr %i, align 4
  %6 = getelementptr i32, ptr %a, i32 %i10
  %a11 = load i32, ptr %6, align 4
  %k12 = load i32, ptr %k, align 4
  %7 = getelementptr i32, ptr %a, i32 %k12
  store i32 %a11, ptr %7, align 4
  %t13 = load i32, ptr %t, align 4
  %i14 = load i32, ptr %i, align 4
  %8 = getelementptr i32, ptr %a, i32 %i14
  store i32 %t13, ptr %8, align 4
  %i15 = load i32, ptr %i, align 4
  %9 = add i32 %i15, 1
  store i32 %9, ptr %i, align 4
  br label %condition

postWhile:                                        ; preds = %condition
  ret void
}

define void @printAll(ptr %a, i32 %n) {
entry:
  %i = alloca i32, align 4
  %n1 = alloca i32, align 4
  store i32 %n, ptr %n1, align 4
  store i32 0, ptr %i, align 4
  br label %condition

condition:                                        ; preds = %body, %entry
  %i2 = load i32, ptr %i, align 4
  %n3 = load i32, ptr %n1, align 4
  %0 = icmp slt i32 %i2, %n3
  %1 = zext i1 %0 to i32
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %body, label %postWhile

body:                                             ; preds = %condition
  %i4 = load i32, ptr %i, align 4
  %3 = getelementptr i32, ptr %a, i32 %i4
  %a5 = load i32, ptr %3, align 4
  call void @output(i32 %a5)
  %i6 = load i32, ptr %i, align 4
  %4 = add i32 %i6, 1
  store i32 %4, ptr %i, align 4
  br label %condition

postWhile:                                        ; preds = %condition
  ret void
}

define i32 @main() {
entry:
  store i32 42, ptr @data, align 4
  store i32 7, ptr getelementptr (i32, ptr @data, i32 1), align 4
  store i32 19, ptr getelementptr (i32, ptr @data, i32 2), align 4
  store i32 3, ptr getelementptr (i32, ptr @data, i32 3), align 4
  store i32 88, ptr getelementptr (i32, ptr @data, i32 4), align 4
  store i32 0, ptr getelementptr (i32, ptr @data, i32 5), align 4
  store i32 25, ptr getelementptr (i32, ptr @data, i32 6), align 4
  store i32 7, ptr getelementptr (i32, ptr @data, i32 7), align 4
  call void @sort(ptr @data, i32 0, i32 8)
  call void @printAll(ptr @data, i32 8)
  ret i32 0

afterRet:                                         ; No predecessors!
  ret i32 0
}
