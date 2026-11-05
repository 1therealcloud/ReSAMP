.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _sub_5827A0
.text segment byte public use32 'CODE'
_sub_5827A0:
fld dword ptr ds:[fOne]
mov eax, ecx
fdiv dword ptr [esp + 4]
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [eax]
fmul dword ptr [eax + 4]
fstp dword ptr [eax + 4]
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
