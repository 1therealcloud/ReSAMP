.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public sub_43e090
.text segment byte public use32 'CODE'
sub_43e090:
fld dword ptr [ecx + 010h]
mov eax, dword ptr [esp + 4]
fadd dword ptr [ecx + 8]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [eax]
fld dword ptr [ecx + 014h]
fadd dword ptr [ecx + 0Ch]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [eax + 4]
mov ecx, dword ptr [ecx + 018h]
mov dword ptr [eax + 8], ecx
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
