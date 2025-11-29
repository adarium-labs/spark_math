# Ada Code Conformance Review and Refactoring Assistant

This short document defines coding conventions for Ada developers. For a more detailed guide, please refer to @01-coding-standards.md

## Naming Conventions to Enforce

### Mandatory Naming Rules

| Element | Convention | Pattern/Rule | Example |
|---------|------------|--------------|---------|
| **Packages** | Pascal_Case with underscore | Noun phrases describing abstraction | `Command_Line_Parser` |
| **Types** | Pascal_Case with underscore | Descriptive nouns | `User_Account_Type` |
| **Subtypes** | Pascal_Case with underscore | Descriptive with constraints | `Valid_Port_Range` |
| **Constants** | ALL_CAPS with underscore | Descriptive, avoid magic numbers | `MAX_RETRY_ATTEMPTS` |
| **Variables** | Pascal_Case with underscore | Intention-revealing nouns | `Current_User_Session` |
| **Procedures** | Pascal_Case | `<Verb><Object><State>` pattern | `Initialize_Database_Connection` |
| **Functions (Boolean)** | Pascal_Case | Predicate clauses (Is_/Has_/Can_/Was_) | `Is_Valid_Email_Address` |
| **Functions (Non-Bool)** | Pascal_Case | Descriptive nouns | `Calculate_Tax_Amount` |
| **Parameters** | Pascal_Case with underscore | Context-specific, descriptive | `Source_File_Path` |
| **Exceptions** | E_Pascal_Case | Error condition description | `E_Invalid_Configuration` |
| **Access Types** | Pascal_Case_Ptr | Clear pointer indication | `User_Account_Ptr` |

### Special Prefixes/Suffixes

- **Interfaces**: `I_` prefix (e.g., `I_Payment_Processor`)
- **Abstract types**: `Abstract_` prefix (e.g., `Abstract_Database_Driver`)
- **Private types**: `_Type` suffix (e.g., `Internal_State_Type`)
- **Arrays**: `_Array` suffix (e.g., `User_Accounts_Array`)
- **Protected Types**: `Protected_` prefix (e.g., `Protected_Message_Queue`)
- **Task Types**: `Task_` prefix (e.g., `Task_Background_Processor`)

## Documentation Requirements

### Package Headers (Mandatory)
Every package must have a comprehensive header:

```ada
--------------------------------------------------------------------------------
--  <project_name> - <project_description>
--  Copyright (c) <year>
--  SPDX-License-Identifier: <license>
--------------------------------------------------------------------------------

--  Package: <Package_Name>
--  
--  Purpose: <Clear description of package responsibility>
--
--  Responsibilities:
--    * <Specific responsibility 1>
--    * <Specific responsibility 2>
--    * <Specific responsibility 3>
--
--  Design Notes (optional):
--    <Description of the package, its intent, etc.>
--
--  External Effects: <Describe side effects or "None" for pure packages>
--  Thread Safety: <Describe thread safety guarantees>
--  SPARK Status: <Compatible/Verified/Not Applicable>
```

### Subprogram Documentation (Required for Public Interface)
All public subprograms need documentation:

```ada
--  <Brief description of what the subprogram does>
--
--  <Detailed description including algorithm, business rules, formula, etc.>
--
--  Time Complexity: <If relevant>
--  Side Effects: <List any side effects>
--
--  **Preconditions:** <If relevant>
--    - <condition 1>
--    - <condition 2>
--
--  **Postconditions:** <If relevant>
--    - <guarantee>
--
--  **SPARK Verification:** <If relevant>
--    - <notes>
--
--  **Usage Example:**
--
--     <code>
--
--  @param <Parameter_Name> <Description of parameter>
--  @return <Description of return value>
--  @exception <Exception_Name> <When this exception is raised>
```

### Type Documentation (When Not Self-Evident)
Document complex types, especially records and enumerations:

```ada
-- <Brief description of the type>
-- <Usage context and constraints>
type <Type_Name> is record
   <Field_Name> : <Type>;  -- <Field description if not obvious>
   <Field_Name> : <Type>;  -- <Field description if not obvious>
end record;
```

### Function Naming
- **Boolean functions**: Must use predicate patterns
  - `Is_Valid` → `Is_Valid_[Context]`
  - `Check_Status` → `Has_Valid_Status` or `Is_Status_Valid`
  - `Validate` → `Is_Valid_[What]`

- **Non-boolean functions**: Should be descriptive nouns
  - `Get_Data` → `Current_[Specific_Data]` or `Calculate_[Result]`
  - `Process` → `Process_[What]_[How]`

### Procedure Naming
- Must follow `<Verb><Object><Context>` pattern:
  - `Setup` → `Initialize_[System/Component]`
  - `Handle_Request` → `Process_[Type]_Request`
  - `Update` → `Update_[What]_[Attribute]`

### Variable and Parameter Naming
- Avoid abbreviations and single letters (except standard loop counters)
- Use intention-revealing names:
  - `Data` → `[Specific_Data_Type]`
  - `Info` → `[Specific_Information]`
  - `Temp` → `Temporary_[Purpose]`