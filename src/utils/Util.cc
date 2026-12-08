/******************************************************************************
 File Name:    Util.cc
 Author:       Micah Schafer
 Date:         December 2, 2026

 Defines extra utilities and functions
 *****************************************************************************/

/*****************************************************************************/
// System Includes

#include <variant>

// Local Includes

#include "Util.hh"

/*********************************************************************
 *
 *********************************************************************/
bool
isArray (VarDeclSymbol sym)
{
  if (std::holds_alternative<const VarDeclNode*> (sym))
    return std::get<const VarDeclNode*> (sym)->arraySize.has_value ();

  if (std::holds_alternative<const ParamDeclNode*> (sym))
    return std::get<const ParamDeclNode*> (sym)->isArray;

  return false;
}