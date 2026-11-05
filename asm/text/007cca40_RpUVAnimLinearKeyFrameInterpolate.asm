.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpUVAnimLinearKeyFrameInterpolate
.text segment byte public use32 'CODE'
_RpUVAnimLinearKeyFrameInterpolate:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 0Ch]
fld dword ptr [esp + 010h]
fsub dword ptr [eax + 4]
fld dword ptr [ecx + 4]
fsub dword ptr [eax + 4]
mov edx, dword ptr [esp + 4]
fdivp st(1), st(0)
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fmul st(0), st(1)
fadd dword ptr [eax + 8]
fstp dword ptr [edx + 8]
fld dword ptr [ecx + 0Ch]
fsub dword ptr [eax + 0Ch]
fmul st(0), st(1)
fadd dword ptr [eax + 0Ch]
fstp dword ptr [edx + 0Ch]
fld dword ptr [ecx + 010h]
fsub dword ptr [eax + 010h]
fmul st(0), st(1)
fadd dword ptr [eax + 010h]
fstp dword ptr [edx + 010h]
fld dword ptr [ecx + 014h]
fsub dword ptr [eax + 014h]
fmul st(0), st(1)
fadd dword ptr [eax + 014h]
fstp dword ptr [edx + 014h]
fld dword ptr [ecx + 018h]
fsub dword ptr [eax + 018h]
fmul st(0), st(1)
fadd dword ptr [eax + 018h]
fstp dword ptr [edx + 018h]
fld dword ptr [ecx + 01Ch]
fsub dword ptr [eax + 01Ch]
fmul st(0), st(1)
fadd dword ptr [eax + 01Ch]
fstp dword ptr [edx + 01Ch]
fstp st(0)
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
