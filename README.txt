Team Members:  Micah Schafer

> make 
     Builds program

> make clean 
     Removes generated files

> make test TEST_DIR=<path-to-test-dir>
     Runs program on all files in directory <path-to-test-dir>

> make lint 

###########################################################################
# Implementation Issues and Solutions
###########################################################################

- Stockpiling errors in semantic analysis to emit
     For the semantic analysis visitor, I decided to give the class a 
     vector to keep track of the errors. I wanted as much information
     as I could be passed along, so I created the exceptions when found
     and placed them in the array as exception pointers.

     The driver will check if the vector is empty, if not, it will emit
     each exception to cerr and exit(1)

- For Semantic Analysis, I had to examine many nodes and their properties.
     This could get complicated with variants, so I had made some helpers
     along the way- checkForInt (NodeVariant& node) checks a operand of 
     a binary expression to see if it resolves to an int type.
     In my utils file, I also have an isArray() function for variables.
     I'd like to make these more organized and general, but was unable to
     find the time so far.

- Another issue I was having with both Semantic Analysis was function return 
     value checking. Ultimately, I decided that since the information has
     to be available both at the declaration point and the return point,
     I created two member fields to keep track across the nodes for each 
     function.

- For Code Generation, the first problem I had was with the operator
     overload return values. All of my visitors so far have implemented 
     the parent virtual Visitor class. The operators all have a return
     type of void, whereas the templated code generation visitor functions
     has a return type of llvm::Value*
     This was side-stepped with a visitor wrapper that I call in the code 
     generation visitor when I need to return a value. It uses a member
     function to get the result and allow the wrapper to return it.

- Return checking again became an issue in Code Generation.
     When in a return statement, since a return statement can be followed
     by any number of grammatic sequences, I had to create a new block for 
     any dead code so that it wouldn't be appended after the return
     terminator.

- I had also, pretty early on, created a helper function for determining the
     llvm types for different nodes (eg. is a var an int or an int[]?).
     THis quickly became too messy for all the logic in one helper, so I 
     made overloaded versions for different kinds of nodes so that the same 
     call could treat each one how it needed to be treated.

###########################################################################
# Linting Report
###########################################################################

No linting this time around, I intend to soon.

###########################################################################
