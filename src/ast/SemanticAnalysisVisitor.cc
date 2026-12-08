/******************************************************************************
 File Name:    SemanticAnalysis.hh
 Description:  Semantic Analysis Visitor class definition for CMinus language
 Author:       Micah Schafer
 Date:         November 16, 2026

 *****************************************************************************/

/*****************************************************************************/
// System Includes

#include <format>
#include <iostream>
#include <ranges>
#include <variant>

// Local Includes

#include "SemanticAnalysisVisitor.hh"
#include "utils/Util.hh"

/*****************************************************************************/
// Class Definition

SemanticAnalysisVisitor::SemanticAnalysisVisitor (std::ostream& out)
    : out_ (out)
{
}

/*********************************************************************
 * Returns reference to the vector of accumulated exception pointers
 *********************************************************************/
const std::vector<std::exception_ptr>&
SemanticAnalysisVisitor::getErrors ()
{
  return errors_;
}

/*********************************************************************
 * Checks that node is of type int
 *********************************************************************/
const bool
SemanticAnalysisVisitor::checkForInt (NodeVariant& node)
{
  if (std::holds_alternative<VarExprNode> (node))
  {
    auto concrete { &std::get<VarExprNode> (node) };
    auto left = std::visit ([&] (const auto& node) { return node->type; },
                            concrete->declNode);

    if (concrete->index == nullptr and isArray (concrete->declNode))
      return false;
    return (left == TypeSpecifier::Int);
  }

  if (std::holds_alternative<BinaryExprNode> (node) ||
      std::holds_alternative<AssignExprNode> (node))
  {
    return true;
  }

  if (std::holds_alternative<CallExprNode> (node))
  {
    auto left = std::get<CallExprNode> (node).declNode->returnType;
    return (left == TypeSpecifier::Int);
  }

  return (std::holds_alternative<NumExprNode> (node));
}

/*****************************************************************************/
// OPERATOR OVERLOADS

/*********************************************************************
 * Checks that the last declaration in a non-empty program is the main method
 *********************************************************************/
void
SemanticAnalysisVisitor::operator() (const ProgramNode& node)
{
  bool ok {};
  if (not node.declarations.empty ())
  {
    if (std::holds_alternative<FunDeclNode> (node.declarations.back ()->data))
    {
      auto funNode = &std::get<FunDeclNode> (node.declarations.back ()->data);
      if (funNode->identifier == "main")
        ok = true;
    }
    if (not ok)
      errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
        std::format ("Main function must be declared last"),
        currentLocation ())));
  }

  for (const auto& decl : node.declarations)
    visit (decl);
}

/*********************************************************************
 * Checks that a var is not declared as void type
 *********************************************************************/
void
SemanticAnalysisVisitor::operator() (const VarDeclNode& node)
{
  if (node.type == TypeSpecifier::Void)
    errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
      std::format ("Variable \'{}\' cannot be void", node.identifier),
      currentLocation ())));
}

/*********************************************************************
 * Checks that a non-void function must return a value (an int)
 * Also resets foundReturnVal_ flag for ReturnStmtNode operator to set
 *********************************************************************/
void
SemanticAnalysisVisitor::operator() (const FunDeclNode& node)
{
  currentRetType_ = node.returnType;
  foundReturnVal_ = false;

  for (const auto& param : node.params)
    visit (param);
  visit (node.body);

  if (currentRetType_ == TypeSpecifier::Int and not foundReturnVal_)
    errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
      std::format ("Non-void function \'{}\' must return a value",
                   node.identifier),
      currentLocation ())));
}

/*********************************************************************
 * Checks that a parameter is not declared as void type
 *********************************************************************/
void
SemanticAnalysisVisitor::operator() (const ParamDeclNode& node)
{
  if (node.type == TypeSpecifier::Void)
    errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
      std::format ("Parameter \'{}\' cannot be void", node.identifier),
      currentLocation ())));
}

/*********************************************************************
 * Creates exception if the current function return type doesn't match the
 * return statement.
 * Sets foundReturnVal_ flag
 *********************************************************************/
void
SemanticAnalysisVisitor::operator() (const ReturnStmtNode& node)
{
  if (node.expr)
  {
    if (currentRetType_ == TypeSpecifier::Void)
      errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
        std::format ("Void function should not return a value."),
        currentLocation ())));
    else
      foundReturnVal_ = true;
  }
}

/*********************************************************************
 * Creates exception if trying to assign to array without index
 *********************************************************************/
void
SemanticAnalysisVisitor::operator() (const AssignExprNode& node)
{
  auto varNode = &std::get<VarExprNode> (node.var->data);
  if (varNode->index == nullptr and isArray (varNode->declNode))
    errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
      std::format ("Variable \'{}\' is an array and can't be assigned",
                   varNode->identifier),
      currentLocation ())));

  visit (node.var);
  visit (node.expression);
}

/*********************************************************************
 * Creates exception if either right or left operand of binary expr isn't a
 * VarExprNpde, CallExprNode, or NumExprNode of type int.
 *********************************************************************/
void
SemanticAnalysisVisitor::operator() (const BinaryExprNode& node)
{
  if (not checkForInt (node.left->data))
    errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
      "Left Operand must be integer type.", currentLocation ())));
  if (not checkForInt (node.right->data))
    errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
      "Right Operand must be integer type.", currentLocation ())));

  visit (node.left);
  visit (node.right);
}

/*********************************************************************
 * Creates Exception if an unindexed VarExprNode is being called with an
 * index
 *********************************************************************/
void
SemanticAnalysisVisitor::operator() (const VarExprNode& node)
{
  if (node.index)
  {
    if (std::holds_alternative<const VarDeclNode*> (node.declNode) and
        !std::get<const VarDeclNode*> (node.declNode)->arraySize)
    {
      errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
        std::format ("Variable \'{}\' cannot be indexed", node.identifier),
        currentLocation ())));
    }

    if (std::holds_alternative<const ParamDeclNode*> (node.declNode) and
        !std::get<const ParamDeclNode*> (node.declNode)->isArray)
    {
      errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
        std::format ("Variable \'{}\' cannot be indexed", node.identifier),
        currentLocation ())));
    }

    visit (node.index);
  }
}

/*********************************************************************
 * Creates Exception if the called function parameters do not match the
 * arguments (Count and type)
 *********************************************************************/
void
SemanticAnalysisVisitor::operator() (const CallExprNode& node)
{
  if (node.args.size () != node.declNode->params.size ())
  {
    errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
      std::format ("Function {} called with invalid number of arguments. "
                   "Params: {}, Args: {}",
                   node.identifier,
                   node.declNode->params.size (),
                   node.args.size ()),
      currentLocation ())));
  }
  else
  {
    for (const auto& [arg, par] :
         std::views::zip (node.args, node.declNode->params))
    {
      const auto& param = std::get<ParamDeclNode> (par->data);

      bool ok {};
      if (param.isArray)
      {
        const auto* var = std::get_if<VarExprNode> (&arg->data);
        ok = (var and var->index == nullptr and isArray (var->declNode));
      }
      else
        ok = checkForInt (arg->data);

      if (not ok)
        errors_.emplace_back (std::make_exception_ptr (SemanticErrorException (
          std::format ("Invalid argument in call to '{}'", node.identifier),
          currentLocation ())));
    }
  }

  for (auto& arg : node.args)
    visit (arg);
}