.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fOne:byte
public _sub_677E30
.text segment byte public use32 'CODE'
_sub_677E30:
fld dword ptr ds:[fOne]
mov eax, dword ptr [esp + 8]
fdiv dword ptr [esp + 0Ch]
fld st(0)
fmul dword ptr [eax + 4]
fxch st(1)
fmul dword ptr [eax]
mov eax, dword ptr [esp + 4]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
