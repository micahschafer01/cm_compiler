/******************************************************************************
 File Name:    Scanner.hh
 Description:  Scanner class for CMinus language
 Author:       Micah Schafer
 Date:         December 2, 2026

 *****************************************************************************/

#pragma once

/*****************************************************************************/
// System Includes

// Local Includes

#include "tokenizing/SourceLocation.hh"
#include "tokenizing/Token.hh"

/*****************************************************************************/
// Class definition

class Scanner
{
public:
  explicit Scanner (std::string source);

  Token
  scanNext ();

private:
  [[nodiscard]]
  int
  peek () const;

  int
  advance ();

  int
  lookAhead ();

  bool
  isLetter (int c);

  bool
  isNumber (int c);

  void
  skipWhitespaceAndComments ();

  void
  skipCommentBlock ();

  Token
  scanIdentifier ();

  Token
  scanNumber ();

  void
  putBack ();

private:
  std::string source_;
  size_t cursor_ { 0 };
  SourceLocation location_;
};
