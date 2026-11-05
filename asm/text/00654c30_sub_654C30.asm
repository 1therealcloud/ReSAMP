.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858f9c:byte
public _sub_654C30
.text segment byte public use32 'CODE'
_sub_654C30:
sub esp, 0Ch
fld dword ptr [ecx + 02Ch]
mov eax, dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858f9c]
fld dword ptr [ecx + 030h]
fmul dword ptr ds:[unk_858f9c]
fld dword ptr [ecx + 034h]
fmul dword ptr ds:[unk_858f9c]
fstp dword ptr [esp + 8]
fxch st(1)
fadd dword ptr [eax]
fstp dword ptr [eax]
fadd dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fld dword ptr [esp + 8]
fadd dword ptr [eax + 8]
fstp dword ptr [eax + 8]
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
