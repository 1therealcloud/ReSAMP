.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __ftol2
public loc_821b63
public loc_821b87
public loc_821b9f
public loc_821bb3
.text segment byte public use32 'CODE'
__ftol2:
push ebp
mov ebp, esp
sub esp, 020h
and esp, 0FFFFFFF0h
fld st(0)
fst dword ptr [esp + 018h]
fistp qword ptr [esp + 010h]
fild qword ptr [esp + 010h]
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_821b9f
loc_821b63:
fsubp st(1), st(0)
test edx, edx
jns short loc_821b87
fstp dword ptr [esp]
mov ecx, dword ptr [esp]
xor ecx, 080000000h
add ecx, 07FFFFFFFh
adc eax, 0
mov edx, dword ptr [esp + 014h]
adc edx, 0
jmp short loc_821bb3
loc_821b87:
fstp dword ptr [esp]
mov ecx, dword ptr [esp]
add ecx, 07FFFFFFFh
sbb eax, 0
mov edx, dword ptr [esp + 014h]
sbb edx, 0
jmp short loc_821bb3
loc_821b9f:
mov edx, dword ptr [esp + 014h]
test edx, 07FFFFFFFh
jne short loc_821b63
fstp dword ptr [esp + 018h]
fstp dword ptr [esp + 018h]
loc_821bb3:
leave
ret
.text ends
end
