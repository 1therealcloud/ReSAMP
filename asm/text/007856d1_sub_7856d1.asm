.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7856d1
.text segment byte public use32 'CODE'
sub_7856d1:
mov edx, dword ptr [esp + 8]
fld qword ptr [esp + 010h]
mov eax, dword ptr [esp + 4]
fstp qword ptr [ecx + 010h]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], eax
or eax, 0FFFFFFFFh
mov dword ptr [ecx + 0Ch], edx
xor edx, edx
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 01Ch], eax
mov dword ptr [ecx + 020h], eax
mov dword ptr [ecx + 024h], eax
mov dword ptr [ecx + 028h], eax
mov dword ptr [ecx + 02Ch], eax
mov dword ptr [ecx + 030h], eax
mov dword ptr [ecx + 034h], eax
mov dword ptr [ecx + 038h], eax
mov dword ptr [ecx + 03Ch], eax
mov dword ptr [ecx + 050h], eax
mov dword ptr [ecx + 058h], eax
mov dword ptr [ecx + 018h], edx
mov dword ptr [ecx + 040h], edx
mov dword ptr [ecx + 044h], edx
mov dword ptr [ecx + 048h], edx
mov dword ptr [ecx + 04Ch], edx
mov dword ptr [ecx + 054h], edx
xor eax, eax
ret 014h
.text ends
end
