.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpUVAnimLinearKeyFrameAdd
.text segment byte public use32 'CODE'
_RpUVAnimLinearKeyFrameAdd:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
fld dword ptr [ecx + 8]
fmul dword ptr [eax + 8]
fld dword ptr [ecx + 010h]
fmul dword ptr [eax + 0Ch]
faddp st(1), st(0)
fstp dword ptr [edx + 8]
fld dword ptr [ecx + 0Ch]
fmul dword ptr [eax + 8]
fld dword ptr [ecx + 014h]
fmul dword ptr [eax + 0Ch]
faddp st(1), st(0)
fstp dword ptr [edx + 0Ch]
fld dword ptr [ecx + 010h]
fmul dword ptr [eax + 014h]
fld dword ptr [ecx + 8]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fstp dword ptr [edx + 010h]
fld dword ptr [ecx + 014h]
fmul dword ptr [eax + 014h]
fld dword ptr [ecx + 0Ch]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fstp dword ptr [edx + 014h]
fld dword ptr [ecx + 018h]
fadd dword ptr [eax + 018h]
fstp dword ptr [edx + 018h]
fld dword ptr [ecx + 01Ch]
fadd dword ptr [eax + 01Ch]
fstp dword ptr [edx + 01Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
