/******************************************************************************
 File Name:    SemanticAnalysis.hh
 Description:  Semantic Analysis Visitor class definition for CMinus language
 Author:       Micah Schafer
 Date:         November 16, 2026

 *****************************************************************************/

#pragma once

/*****************************************************************************/
// System Includes

#include <ostream>

// Local Includes

#include "Visitor.hh"
#include "ast/Ast.hh"
#include "exceptions/Exceptions.hh" // IWYU pragma: keep

/*****************************************************************************/
// Class Definition

class SemanticAnalysisVisitor : public Visitor
{
public:
  explicit SemanticAnalysisVisitor (std::ostream& out);

  const std::vector<std::exception_ptr>&
  getErrors ();

  const bool
  checkForInt (NodeVariant& node);

  void
  operator() (const ProgramNode& node) override;

  void
  operator() (const VarDeclNode& node) override;

  void
  operator() (const FunDeclNode& node) override;

  void
  operator() (const ParamDeclNode& node) override;

  void
  operator() (const ReturnStmtNode& node) override;

  void
  operator() (const AssignExprNode& node) override;

  void
  operator() (const BinaryExprNode& node) override;

  void
  operator() (const VarExprNode& node) override;

  void
  operator() (const CallExprNode& node) override;

private:
  std::vector<std::exception_ptr> errors_ {};
  std::ostream& out_;

  // Members for function return checks
  TypeSpecifier currentRetType_ {};
  bool foundReturnVal_ {};
};