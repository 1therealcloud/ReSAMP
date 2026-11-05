.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_70F890
.text segment byte public use32 'CODE'
_sub_70F890:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
fld dword ptr [edx + 8]
fmul dword ptr [eax + 4]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 4]
fsubp st(1), st(0)
fstp dword ptr [ecx]
fld dword ptr [eax + 8]
fmul dword ptr [edx]
fld dword ptr [eax]
fmul dword ptr [edx + 8]
fsubp st(1), st(0)
fstp dword ptr [ecx + 4]
fld dword ptr [eax]
fmul dword ptr [edx + 4]
fld dword ptr [edx]
fmul dword ptr [eax + 4]
fsubp st(1), st(0)
fstp dword ptr [ecx + 8]
ret 8
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
