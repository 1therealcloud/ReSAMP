.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c84:byte
public sub_5f1600
.text segment byte public use32 'CODE'
sub_5f1600:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
mov dword ptr [eax + 4], 0
mov dword ptr [eax], 0
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
fld dword ptr [ecx + 0Ch]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [ecx + 010h]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 018h]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [ecx + 01Ch]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [ecx + 024h]
fadd dword ptr [eax]
fstp dword ptr [eax]
fld dword ptr [ecx + 028h]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [eax]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [eax]
fld dword ptr [eax + 4]
fmul dword ptr ds:[unk_858c84]
fstp dword ptr [eax + 4]
ret
db 090h,090h,090h
.text ends
end
