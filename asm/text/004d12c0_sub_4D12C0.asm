.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4D12C0
.text segment byte public use32 'CODE'
_sub_4D12C0:
fld dword ptr [ecx + 0Ch]
fld dword ptr [ecx + 8]
fld dword ptr [ecx + 4]
fld dword ptr [ecx]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(4)
fmul st(0), st(5)
faddp st(1), st(0)
fstp st(4)
fstp st(0)
fstp st(0)
fstp st(0)
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
