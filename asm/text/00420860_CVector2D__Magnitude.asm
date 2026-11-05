.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CVector2D__Magnitude
.text segment byte public use32 'CODE'
CVector2D__Magnitude:
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
