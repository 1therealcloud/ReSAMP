.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_459350
public loc_459358
.text segment byte public use32 'CODE'
sub_459350:
lea eax, [ecx + 8]
mov ecx, 3
loc_459358:
fld dword ptr [esp + 4]
add eax, 010h
dec ecx
fmul dword ptr [eax - 018h]
fstp dword ptr [eax - 018h]
fld dword ptr [esp + 4]
fmul dword ptr [eax - 014h]
fstp dword ptr [eax - 014h]
fld dword ptr [esp + 4]
fmul dword ptr [eax - 010h]
fstp dword ptr [eax - 010h]
jne short loc_459358
ret 4
db 090h
.text ends
end
