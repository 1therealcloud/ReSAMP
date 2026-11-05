.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
public sub_5f1b00
public loc_5f1b18
public loc_5f1b28
public loc_5f1b2b
.text segment byte public use32 'CODE'
sub_5f1b00:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 01Ch]
sub esp, 0Ch
test ecx, 0400000h
je short loc_5f1b18
xor al, al
add esp, 0Ch
ret
loc_5f1b18:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_5f1b28
lea eax, [ecx + 030h]
jmp short loc_5f1b2b
loc_5f1b28:
add eax, 4
loc_5f1b2b:
fld dword ptr [ecx + 010h]
push 0
fadd dword ptr [eax]
push 0
push 0
push 1
fstp dword ptr [esp + 010h]
push 0
fld dword ptr [ecx + 014h]
push 0
fadd dword ptr [eax + 4]
push 1
fstp dword ptr [esp + 020h]
fld dword ptr [ecx + 018h]
lea ecx, [esp + 01Ch]
fadd dword ptr [eax + 8]
push ecx
push eax
fstp dword ptr [esp + 02Ch]
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
