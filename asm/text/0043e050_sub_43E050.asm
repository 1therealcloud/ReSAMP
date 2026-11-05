.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b8c:byte
public _sub_43E050
.text segment byte public use32 'CODE'
_sub_43E050:
fld dword ptr [ecx + 8]
mov eax, dword ptr [esp + 4]
fadd dword ptr [ecx]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [eax]
fld dword ptr [ecx + 0Ch]
fadd dword ptr [ecx + 4]
mov ecx, dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [ecx]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
