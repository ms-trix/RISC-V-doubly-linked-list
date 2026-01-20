# ===============================================================
# Duomenų Sekcija
# ===============================================================
.data
msg_start:          .string "\n--- Programos Testavimas Pradetas ---\n"
msg_init_mem:       .string "\n1. Inicijuojama atminties valdymo sistema...\n"
msg_create_list:    .string "2. Kuriamas tuscias saraso aprasas (descriptor)...\n"
msg_add_tail:       .string "3. Pridedami simboliai 'B', 'C', 'D' i saraso gala...\n"
msg_print_list:     .string "   Sarasas dabar: "
msg_add_head:       .string "\n4. Pridedamas simbolis 'A' i saraso prieki...\n"
msg_print_backwards:.string "   Sarasas atbulai: "
msg_find_val:       .string "\n5. Ieskoma reiksmes 'B'. Rasta pozicijoje: "
msg_find_pos:       .string "6. Ieskoma reiksmes pozicijoje 0. Rasta reiksme: "
msg_remove_b:       .string "\n7. Salinamas elementas su reiksme 'B' (is vidurio)...\n"
msg_remove_a:       .string "8. Salinamas elementas su reiksme 'A' (is pradzios)...\n"
msg_final_list:     .string "   Galutinis sarasas: "
msg_end:            .string "\n--- Programos Testavimas Baigtas ---\n"
newline:            .string "\n"
quote_open:         .string "'"
quote_close:        .string "'"
arrow_str:          .string " -> "
null_only_str:      .string "NULL\n"
oom_msg:            .string "\nKLAIDA: Pritruko atminties!\n"

# ===============================================================
# Atminties Blokas (Heap) - Specifikacija 2.0
# ===============================================================
.align 4
atminties_blokas:          .zero 96 # Atitinka specifikaciją
laisvos_atminties_pradzia: .word 0     
atminties_pabaiga:         .word 0     

# ===============================================================
# Pagrindinė Programa (main)
# ===============================================================
.text
.globl main
main:
    # --- ABI PATAISYMAS (Prologas) ---
    addi sp, sp, -16 # Buvo -12
    sw ra, 12(sp)    # Buvo 8(sp)
    sw s0, 8(sp)     # Buvo 4(sp)
    sw s1, 4(sp)     # Buvo 0(sp)
    
    # --- PRADŽIA ---
    lui a0, %hi(msg_start)
    addi a0,a0,%lo(msg_start)
    addi a7, zero, 4
    ecall
    
    lui a0, %hi(msg_init_mem)
    addi a0,a0,%lo(msg_init_mem)
    addi a7, zero, 4
    ecall
    jal ra, atminties_iniciavimas 

    # --- SĄRAŠO SUKŪRIMAS ---
    lui a0, %hi(msg_create_list)
    addi a0,a0,%lo(msg_create_list)
    addi a7, zero, 4
    ecall
    jal ra, saraso_sukurimas
    addi s0, a0, 0 # s0 = apraso adresas

    # --- ELEMENTŲ PRIDĖJIMAS Į GALĄ ---
    lui a0, %hi(msg_add_tail)
    addi a0,a0,%lo(msg_add_tail)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    addi a1, zero, 66 # 'B'
    jal ra, prideti_i_gala
    addi a0, s0,0
    addi a1, zero, 67 # 'C'
    jal ra,prideti_i_gala
    addi a0, s0,0
    addi a1, zero, 68 # 'D'
    jal ra, prideti_i_gala
    lui a0, %hi(msg_print_list)
    addi a0,a0,%lo(msg_print_list)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    jal ra,spausdinti_sarasa

    # --- ELEMENTO PRIDĖJIMAS Į PRIEKĮ ---
    lui a0, %hi(msg_add_head)
    addi a0,a0,%lo(msg_add_head)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    addi a1, zero, 65 # 'A'
    jal ra, prideti_i_prieki
    lui a0, %hi(msg_print_list)
    addi a0,a0,%lo(msg_print_list)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    jal ra, spausdinti_sarasa
    lui a0, %hi(msg_print_backwards)
    addi a0,a0,%lo(msg_print_backwards)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    jal ra, spausdinti_atbulai

    # --- PAIEŠKOS FUNKCIJŲ TESTAVIMAS ---
    lui a0, %hi(msg_find_val)
    addi a0,a0,%lo(msg_find_val)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    addi a1, zero, 66 # Ieškome 'B'
    jal ra, rasti_pagal_reiksme
    addi s1, a0,0 
    addi a0, s1,0
    addi a7, zero, 1
    ecall
    lui a0, %hi(newline)
    addi a0,a0,%lo(newline)
    addi a7, zero, 4
    ecall
    lui a0, %hi(msg_find_pos)
    addi a0,a0,%lo(msg_find_pos)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    addi a1, zero, 0 # Ieškome pozicijos 0
    jal ra, rasti_pagal_pozicija
    addi s1, a0,0
    lb a0, 8(s1)
    addi a7, zero, 11
    ecall
    lui a0, %hi(newline)
    addi a0,a0,%lo(newline)
    addi a7, zero, 4
    ecall

    # --- ELEMENTŲ ŠALINIMO TESTAVIMAS ---
    lui a0, %hi(msg_remove_b)
    addi a0,a0,%lo(msg_remove_b)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    addi a1, zero, 66 # Šaliname 'B'
    jal ra, pasalinti_elementa
    lui a0, %hi(msg_print_list)
    addi a0,a0,%lo(msg_print_list)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    jal ra, spausdinti_sarasa
    lui a0, %hi(msg_remove_a)
    addi a0,a0,%lo(msg_remove_a)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    addi a1, zero, 65 # Šaliname 'A'
    jal ra, pasalinti_elementa
    lui a0, %hi(msg_final_list)
    addi a0,a0,%lo(msg_final_list)
    addi a7, zero, 4
    ecall
    addi a0, s0,0
    jal ra, spausdinti_sarasa

    # --- PROGRAMOS PABAIGA ---
    lui a0, %hi(msg_end)
    addi a0,a0,%lo(msg_end)
    addi a7, zero, 4
    ecall
    
    # --- ABI PATAISYMAS (Epilogas) ---
    lw ra, 12(sp)    # Buvo 8(sp)
    lw s0, 8(sp)     # Buvo 4(sp)
    lw s1, 4(sp)     # Buvo 0(sp)
    addi sp, sp, 16 # Buvo 12
    
    addi a7, zero, 10
    ecall

# ===============================================================
# Funkcijų Implementacijos
# ===============================================================

# ---------------------------------------------------------------
# Funkcija: atminties_iniciavimas
# ---------------------------------------------------------------
atminties_iniciavimas:
    lui t0, %hi(laisvos_atminties_pradzia)
    addi t0,t0,%lo(laisvos_atminties_pradzia)
    lui t1, %hi(atminties_blokas)
    addi t1,t1,%lo(atminties_blokas)
    sw t1, 0(t0) 
    lui t0, %hi(atminties_pabaiga)
    addi t0,t0,%lo(atminties_pabaiga)
    addi t2, zero, 96
    add t1, t1, t2 
    sw t1, 0(t0) 
    jalr zero,ra,0

# ---------------------------------------------------------------
# Funkcija: 2.0 skirti_atminti_mazgui
# (ABI PATAISYMAS: -4 pakeista į -16)
# ---------------------------------------------------------------
skirti_atminti_mazgui:
    addi sp, sp, -16 # Buvo -4
    sw ra, 12(sp)    # Buvo 0(sp)

    lui t0, %hi(laisvos_atminties_pradzia)
    addi t0,t0,%lo(laisvos_atminties_pradzia)
    lui t1, %hi(atminties_pabaiga)
    addi t1,t1,%lo(atminties_pabaiga)
    lw a0, 0(t0) 
    lw t2, 0(t1) 
    addi t3, zero, 12
    add t3, a0, t3 
    blt t2, t3, alloc_out_of_memory 
    sw t3, 0(t0)
    jal zero, alloc_success
    
alloc_out_of_memory:
    lui a0, %hi(oom_msg)
    addi a0,a0,%lo(oom_msg)
    addi a7, zero, 4
    ecall
    addi a0, zero, 0
    
alloc_success:
    lw ra, 12(sp)    # Buvo 0(sp)
    addi sp, sp, 16 # Buvo 4
    jalr zero,ra,0

# ---------------------------------------------------------------
# Funkcija: 2.1 saraso_sukurimas
# (ABI PATAISYMAS: -4 pakeista į -16)
# ---------------------------------------------------------------
saraso_sukurimas:
    addi sp, sp, -16 # Buvo -4
    sw ra, 12(sp)    # Buvo 0(sp)
    
    jal ra, skirti_atminti_mazgui 
    beq a0,zero,create_list_fail
    sw zero, 0(a0) 
    sw zero, 4(a0) 
    
create_list_fail:
    lw ra, 12(sp)    # Buvo 0(sp)
    addi sp, sp, 16 # Buvo 4
    jalr zero,ra,0

# ---------------------------------------------------------------
# Funkcija: 2.2.1 prideti_i_prieki
# (ABI PATAISYMAS: -20 pakeista į -32)
# ---------------------------------------------------------------
prideti_i_prieki:
    addi sp, sp, -32 # Buvo -20
    sw ra, 28(sp)    # Buvo 16(sp)
    sw s0, 24(sp)    # Buvo 12(sp)
    sw s1, 20(sp)    # Buvo 8(sp)
    sw s2, 16(sp)    # Buvo 4(sp)
    sw s3, 12(sp)    # Buvo 0(sp)
    
    addi s0, a0,0 
    addi s3, a1,0 
    jal ra, skirti_atminti_mazgui
    beq a0, zero, add_head_exit 
    addi s1, a0,0 
    sb s3, 8(s1)
    sw zero, 0(s1) 
    lw s2, 0(s0)   
    sw s2, 4(s1)   
    beq s2, zero, add_head_empty
    sw s1, 0(s2)   
    jal zero, add_head_update_descriptor
add_head_empty:
    sw s1, 4(s0)   
add_head_update_descriptor:
    sw s1, 0(s0)   
add_head_exit:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    jalr zero,ra,0

# ---------------------------------------------------------------
# Funkcija: 2.2.2 prideti_i_gala
# (ABI PATAISYMAS: -20 pakeista į -32)
# ---------------------------------------------------------------
prideti_i_gala:
    addi sp, sp, -32 # Buvo -20
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    
    addi s0, a0,0 
    addi s3, a1,0 
    jal ra, skirti_atminti_mazgui
    beq a0, zero, add_tail_exit 
    addi s1, a0,0 
    sb s3, 8(s1)
    sw zero, 4(s1) 
    lw s2, 4(s0)   
    sw s2, 0(s1)   
    beq s2, zero, add_tail_empty
    sw s1, 4(s2)   
    jal zero, add_tail_update_descriptor
add_tail_empty:
    sw s1, 0(s0)   
add_tail_update_descriptor:
    sw s1, 4(s0)   
add_tail_exit:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    jalr zero,ra,0

# ---------------------------------------------------------------
# Funkcija: 2.3 rasti_pagal_reiksme
# (Buvo -16, jau atitiko ABI, palikta)
# ---------------------------------------------------------------
rasti_pagal_reiksme:
    addi sp, sp, -16
    sw ra,12(sp)
    sw s0, 8(sp) 
    sw s1, 4(sp) 
    sw s2, 0(sp) 
    lw s0, 0(a0) 
    addi s1, a1,0    
    addi s2, zero, 0
find_val_loop:
    beq s0, zero, find_val_not_found 
    lb t0, 8(s0) 
    beq t0, s1, find_val_found 
    lw s0, 4(s0)   
    addi s2, s2, 1 
    jal zero, find_val_loop
find_val_found:
    addi a0, s2,0 
    jal zero, find_val_exit
find_val_not_found:
    addi a0, zero, -1
find_val_exit:
    lw ra,12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    jalr zero,ra,0

# ---------------------------------------------------------------
# Funkcija: 2.4 rasti_pagal_pozicija
# (Buvo -16, jau atitiko ABI, palikta)
# ---------------------------------------------------------------
rasti_pagal_pozicija:
    addi sp, sp, -16
    sw ra,12(sp)
    sw s0, 8(sp) 
    sw s1, 4(sp) 
    sw s2, 0(sp) 
    lw s0, 0(a0) 
    addi s1, a1,0    
    addi s2, zero, 0
    blt s1, zero, find_pos_not_found 
find_pos_loop:
    beq s0, zero, find_pos_not_found 
    bge s2, s1, find_pos_found 
    lw s0, 4(s0)   
    addi s2, s2, 1 
    jal zero, find_pos_loop
find_pos_found:
    addi a0, s0,0 
    jal zero, find_pos_exit
find_pos_not_found:
    addi a0, zero, 0
find_pos_exit:
    lw ra,12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    jalr zero,ra,0

# ---------------------------------------------------------------
# Funkcija: 2.5 pasalinti_elementa
# (ABI PATAISYMAS: -24 pakeista į -32)
# ---------------------------------------------------------------
pasalinti_elementa:
    addi sp, sp, -32 # Buvo -24
    sw ra, 28(sp)    # Buvo 20(sp)
    sw s0, 24(sp)    # Buvo 16(sp)
    sw s1, 20(sp)    # Buvo 12(sp)
    sw s2, 16(sp)    # Buvo 8(sp)
    sw s3, 12(sp)    # Buvo 4(sp)
    sw s4, 8(sp)     # Buvo 0(sp)

    addi s0, a0,0
    addi s1, a1,0
    lw s2, 0(s0) 
remove_find_loop:
    beq s2, zero, remove_exit 
    lb t0, 8(s2)
    beq t0, s1, remove_node_found 
    lw s2, 4(s2) 
    jal zero, remove_find_loop
remove_node_found:
    lw s3, 0(s2) 
    lw s4, 4(s2) 
    beq s3, zero, remove_check_next
    sw s4, 4(s3) 
remove_check_next:
    beq s4, zero, remove_update_descriptor
    sw s3, 0(s4) 
remove_update_descriptor:
    bne s3, zero, remove_check_tail_update
    sw s4, 0(s0)
remove_check_tail_update:
    bne s4, zero, remove_exit
    sw s3, 4(s0)
remove_exit:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    addi sp, sp, 32
    jalr zero,ra,0

# ---------------------------------------------------------------
# Funkcija: 2.6 spausdinti_sarasa
# (ABI PATAISYMAS: -8 pakeista į -16)
# ---------------------------------------------------------------
spausdinti_sarasa:
    addi sp, sp, -16 # Buvo -8
    sw ra, 12(sp)    # Buvo 4(sp)
    sw s0, 8(sp)     # Buvo 0(sp)
    
    lw s0, 0(a0) 
    beq s0, zero, print_list_empty 
print_list_loop:
    lui a0, %hi(quote_open)
    addi a0,a0,%lo(quote_open)
    addi a7, zero, 4
    ecall
    lb a0, 8(s0)
    addi a7, zero, 11
    ecall
    lui a0, %hi(quote_open)
    addi a0,a0,%lo(quote_open)
    addi a7, zero, 4
    ecall
    lui a0, %hi(arrow_str)
    addi a0,a0,%lo(arrow_str)
    addi a7, zero, 4
    ecall
    lw s0, 4(s0) 
    bne s0, zero, print_list_loop 
print_list_empty: 
    lui a0, %hi(null_only_str)
    addi a0,a0,%lo(null_only_str)
    addi a7, zero, 4
    ecall
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    jalr zero,ra,0

# ---------------------------------------------------------------
# Funkcija: 2.7 spausdinti_atbulai
# (ABI PATAISYMAS: -8 pakeista į -16)
# ---------------------------------------------------------------
spausdinti_atbulai:
    addi sp, sp, -16 # Buvo -8
    sw ra, 12(sp)    # Buvo 4(sp)
    sw s0, 8(sp)     # Buvo 0(sp)
    
    lw s0, 4(a0) 
    beq s0, zero, print_rev_empty 
print_rev_loop:
    lui a0, %hi(quote_open)
    addi a0,a0,%lo(quote_open)
    addi a7, zero, 4
    ecall
    lb a0, 8(s0)
    addi a7, zero, 11
    ecall
    lui a0, %hi(quote_open)
    addi a0,a0,%lo(quote_open)
    addi a7, zero, 4
    ecall
    lui a0, %hi(arrow_str)
    addi a0,a0,%lo(arrow_str)
    addi a7, zero, 4
    ecall
    lw s0, 0(s0) 
    bne s0, zero, print_rev_loop 
print_rev_empty: 
    lui a0, %hi(null_only_str)
    addi a0,a0,%lo(null_only_str)
    addi a7, zero, 4
    ecall
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    jalr zero,ra,0