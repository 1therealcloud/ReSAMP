.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_54EDF0
.text segment byte public use32 'CODE'
_sub_54EDF0:
mov eax, dword ptr [esp + 8]
fld dword ptr [eax + 0Ch]
mov ecx, dword ptr [esp + 4]
fcos
fld dword ptr [eax + 0Ch]
fsin
mov eax, dword ptr [esp + 0Ch]
fld st(1)
fmul dword ptr [eax]
fld st(1)
fmul dword ptr [eax + 4]
fsubp st(1), st(0)
fstp dword ptr [ecx]
fxch st(1)
fmul dword ptr [eax + 4]
fxch st(1)
fmul dword ptr [eax]
faddp st(1), st(0)
fstp dword ptr [ecx + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
