/******************************************************************************
 File Name:    Util.hh
 Author:       Micah Schafer
 Date:         December 2, 2026

 Defines extra utilities and functions
 *****************************************************************************/

#ifndef UTIL_HH
#define UTIL_HH

/*****************************************************************************/
// System Includes

// Local Includes

#include "ast/Ast.hh"

inline FunDeclNode inputDecl { .returnType = TypeSpecifier::Int,
                               .identifier { "input" } };

// Fuller declaration for output so that argument/parameter mismatch doesn't
// occur
inline FunDeclNode outputDecl { .returnType = TypeSpecifier::Void,
                                .identifier { "output" },
                                .params = []
                                {
                                  std::vector<AstNodePtr> params;
                                  params.push_back (makeAstNode<ParamDeclNode> (
                                    ParamDeclNode { .type = TypeSpecifier::Int,
                                                    .identifier { "x" } }));
                                  return params;
                                }() };

#endif

bool
isArray (VarDeclSymbol sym);