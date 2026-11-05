.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_78572c
public loc_78573e
public loc_7857c2
.text segment byte public use32 'CODE'
sub_78572c:
mov eax, dword ptr [esp + 4]
test eax, eax
jne short loc_78573e
mov eax, 080004005h
jmp near ptr loc_7857c2
loc_78573e:
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], edx
fld qword ptr [eax + 010h]
fstp qword ptr [ecx + 010h]
mov edx, dword ptr [eax + 018h]
mov dword ptr [ecx + 018h], edx
mov edx, dword ptr [eax + 01Ch]
mov dword ptr [ecx + 01Ch], edx
mov edx, dword ptr [eax + 020h]
mov dword ptr [ecx + 020h], edx
mov edx, dword ptr [eax + 024h]
mov dword ptr [ecx + 024h], edx
mov edx, dword ptr [eax + 028h]
mov dword ptr [ecx + 028h], edx
mov edx, dword ptr [eax + 02Ch]
mov dword ptr [ecx + 02Ch], edx
mov edx, dword ptr [eax + 030h]
mov dword ptr [ecx + 030h], edx
mov edx, dword ptr [eax + 034h]
mov dword ptr [ecx + 034h], edx
mov edx, dword ptr [eax + 038h]
mov dword ptr [ecx + 038h], edx
mov edx, dword ptr [eax + 03Ch]
mov dword ptr [ecx + 03Ch], edx
mov edx, dword ptr [eax + 040h]
mov dword ptr [ecx + 040h], edx
mov edx, dword ptr [eax + 044h]
mov dword ptr [ecx + 044h], edx
mov edx, dword ptr [eax + 048h]
mov dword ptr [ecx + 048h], edx
mov edx, dword ptr [eax + 04Ch]
mov dword ptr [ecx + 04Ch], edx
mov edx, dword ptr [eax + 050h]
mov dword ptr [ecx + 050h], edx
mov edx, dword ptr [eax + 054h]
mov dword ptr [ecx + 054h], edx
mov eax, dword ptr [eax + 058h]
mov dword ptr [ecx + 058h], eax
xor eax, eax
loc_7857c2:
ret 4
.text ends
end
