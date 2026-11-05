.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_45af40
public loc_45af48
.text segment byte public use32 'CODE'
sub_45af40:
lea eax, [ecx + 8]
mov ecx, 4
loc_45af48:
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
jne short loc_45af48
ret 4
db 090h
.text ends
end
