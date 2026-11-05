.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwSqrt:near
public _RtQuatModulus
.text segment byte public use32 'CODE'
_RtQuatModulus:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 4]
fld dword ptr [eax]
fld dword ptr [eax + 8]
fld dword ptr [eax + 0Ch]
fld st(2)
fmul st(0), st(3)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fstp dword ptr [esp + 4]
mov eax, dword ptr [esp + 4]
fstp st(0)
fstp st(0)
fstp st(0)
fstp st(0)
push eax
call near ptr __rwSqrt
add esp, 4
ret
db 090h
.text ends
end
