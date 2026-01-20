# RISC-V-doubly-linked-list

Project Overview
A complete implementation of a doubly linked list in RISC-V assembly (RV32I), demonstrating fundamental data structure operations and low-level memory management. The program runs on RISC-V simulators (RARS/Ripes) and includes manual memory allocation without operating system support.

 Learning Objectives / Mokymosi Tikslai
This project demonstrates understanding of:
- Low-level memory management
- Pointer manipulation in assembly
- Data structure implementation without high-level abstractions
- RISC-V instruction set architecture
- Calling conventions and stack management
- Edge case handling in algorithms



**Key Features:**

- Manual memory management with custom heap allocation
- Doubly linked list with descriptor (head/tail pointers)
- Complete set of list operations (insert, delete, search, print)
- Bidirectional traversal support
- Comprehensive test suite in main function



# Data Structure / Duomenų Struktūra
Node Structure / Mazgo Struktūra
Each node is 12 bytes with the following memory layout:
Offset | Size | Field
-------|------|-------
0      | 4B   | prev  (pointer to previous node)
4      | 4B   | next  (pointer to next node)
8      | 1B   | data  (char value)
9-11   | 3B   | padding (alignment)


Descriptor Structure / Aprašo Struktūra
Offset | Size | Field
-------|------|-------
0      | 4B   | head  (pointer to first node)
4      | 4B   | tail  (pointer to last node)

Visual Representation / Vizualinis Vaizdavimas
```text
Descriptor       Node (A)           Node (B)           Node (C)
+----------+  +->+----------+    +->+----------+    +->+----------+
| head  ------+  | data='A' |    |  | data='B' |    |  | data='C' |
|          |     | next  --------+  | next  --------+  | next=NULL|
| tail  ------+  | prev=NULL| <-----| prev     | <-----| prev     |
+----------+  |  +----------+       +----------+       +----------+
              |                                                   ^
              +---------------------------------------------------+
```

 Implemented Functions
**Memory Management**
Initializes the memory management system.
- Sets up the heap boundaries
- Prepares 96 bytes for up to 8 nodes

**skirti_atminti_mazgui**
Allocates 12 bytes for a new node.
- Returns: Address of allocated memory or NULL if out of memory
- Note: Custom heap allocator without OS support

List Operations / Sąrašo Operacijos
**saraso_sukurimas**
Creates an empty list descriptor.
- Returns: Pointer to descriptor with NULL head and tail

**prideti_i_prieki (Insert at Head)**
Inserts a new node at the beginning of the list.

Parameters:
- a0: Descriptor address
- a1: Character value
  Updates: Both forward and backward links

**prideti_i_gala (Insert at Tail)**
Inserts a new node at the end of the list.

Parameters:
- a0: Descriptor address
- a1: Character value
  Updates: Both forward and backward links

**rasti_pagal_reiksme (Search by Value)**
Finds the first occurrence of a value.

Parameters:
- a0: Descriptor address
- a1: Character to search
  Returns: Index (0-based) or -1 if not found

**rasti_pagal_pozicija (Search by Position)**
Finds a node at a specific position.

Parameters:
- a0: Descriptor address
- a1: Position index
  Returns: Node address or NULL if out of bounds

**pasalinti_elementa (Remove Element)**
Removes the first node with specified value.

Parameters:
- a0: Descriptor address
- a1: Character value to remove
  Handles: Head, tail, and middle removal cases

**spausdinti_sarasa (Print Forward)**
Prints the list from head to tail.

- Format: 'A' -> 'B' -> 'C' -> NULL

**spausdinti_atbulai (Print Backward)**
Prints the list from tail to head.

- Format: 'C' -> 'B' -> 'A' -> NULL
Purpose: Verifies backward link integrity


# Test Cases / Testavimo Atvejai
The main function executes a comprehensive test sequence:

**Initialization** - Set up memory management
**Create List** - Initialize empty descriptor
**Add to Tail** - Insert 'B', 'C', 'D' → B -> C -> D
**Add to Head** - Insert 'A' → A -> B -> C -> D
**Print Both Ways** - Verify forward and backward traversal
**Search by Value** - Find 'B' (should return index 1)
**Search by Position** - Get value at index 0 (should return 'A')
**Remove Middle** - Delete 'B' → A -> C -> D
**Remove Head** - Delete 'A' → C -> D

Expected Output:

--- Programos Testavimas Pradetas ---
1. Inicijuojama atminties valdymo sistema...
2. Kuriamas tuscias saraso aprasas (descriptor)...
3. Pridedami simboliai 'B', 'C', 'D' i saraso gala...
   Sarasas dabar: 'B' -> 'C' -> 'D' -> NULL
4. Pridedamas simbolis 'A' i saraso prieki...
   Sarasas dabar: 'A' -> 'B' -> 'C' -> 'D' -> NULL
   Sarasas atbulai: 'D' -> 'C' -> 'B' -> 'A' -> NULL
5. Ieskoma reiksmes 'B'. Rasta pozicijoje: 1
6. Ieskoma reiksmes pozicijoje 0. Rasta reiksme: A
7. Salinamas elementas su reiksme 'B' (is vidurio)...
   Sarasas dabar: 'A' -> 'C' -> 'D' -> NULL
8. Salinamas elementas su reiksme 'A' (is pradzios)...
   Galutinis sarasas: 'C' -> 'D' -> NULL
   
--- Programos Testavimas Baigtas ---

 # Technical Requirements / Techniniai Reikalavimai

Platform: RISC-V 32-bit (RV32I)
Simulator: RARS or Ripes
ABI Compliance: Follows RISC-V calling conventions
Stack Alignment: 16-byte aligned stack frames
Memory: 96-byte pre-allocated heap (8 nodes)

Key Assembly Instructions Used:

lb/sb - Byte load/store for char data

lw/sw - Word load/store for pointers

jal/jalr - Function calls

ecall - System calls (print, exit)

# IMPORTANT NOTES

- Function names and register conventions are fixed per assignment requirements
- Memory is pre-allocated (no OS memory allocation calls)
- All pointer operations handle edge cases (empty list, single element, etc.)
- Stack frames are 16-byte aligned for ABI compliance
- The code includes extensive Lithuanian comments for educational purposes
