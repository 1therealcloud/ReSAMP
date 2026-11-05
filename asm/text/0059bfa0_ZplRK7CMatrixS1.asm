.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZplRK7CMatrixS1_
.text segment byte public use32 'CODE'
_ZplRK7CMatrixS1_:
sub esp, 04Ch
mov eax, dword ptr [esp + 054h]
mov ecx, dword ptr [esp + 058h]
fld dword ptr [eax]
fadd dword ptr [ecx]
push esi
push edi
lea esi, [esp + 0Ch]
fstp dword ptr [esp + 0Ch]
xor edx, edx
fld dword ptr [eax + 4]
mov dword ptr [esp + 8], edx
fadd dword ptr [ecx + 4]
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 8]
fadd dword ptr [ecx + 8]
fstp dword ptr [esp + 014h]
fld dword ptr [eax + 010h]
fadd dword ptr [ecx + 010h]
fstp dword ptr [esp + 01Ch]
fld dword ptr [eax + 014h]
fadd dword ptr [ecx + 014h]
fstp dword ptr [esp + 020h]
fld dword ptr [eax + 018h]
fadd dword ptr [ecx + 018h]
fstp dword ptr [esp + 024h]
fld dword ptr [eax + 020h]
fadd dword ptr [ecx + 020h]
fstp dword ptr [esp + 02Ch]
fld dword ptr [eax + 024h]
fadd dword ptr [ecx + 024h]
fstp dword ptr [esp + 030h]
fld dword ptr [eax + 028h]
fadd dword ptr [ecx + 028h]
fstp dword ptr [esp + 034h]
fld dword ptr [eax + 030h]
fadd dword ptr [ecx + 030h]
fstp dword ptr [esp + 03Ch]
fld dword ptr [eax + 034h]
fadd dword ptr [ecx + 034h]
fstp dword ptr [esp + 040h]
fld dword ptr [eax + 038h]
mov eax, dword ptr [esp + 058h]
fadd dword ptr [ecx + 038h]
mov ecx, 010h
mov edi, eax
mov dword ptr [eax + 040h], edx
fstp dword ptr [esp + 044h]
rep movsd
pop edi
mov dword ptr [eax + 044h], edx
pop esi
add esp, 04Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
