.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpHAnimKeyFrameAdd
.text segment byte public use32 'CODE'
_RpHAnimKeyFrameAdd:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 8]
mov edx, dword ptr [esp + 4]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 014h]
fld dword ptr [eax + 0Ch]
fmul dword ptr [ecx + 0Ch]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [eax + 010h]
fmul dword ptr [ecx + 010h]
faddp st(1), st(0)
fsubp st(1), st(0)
fstp dword ptr [edx + 014h]
fld dword ptr [ecx + 0Ch]
fmul dword ptr [eax + 010h]
fld dword ptr [eax + 0Ch]
fmul dword ptr [ecx + 010h]
fsubp st(1), st(0)
fstp dword ptr [edx + 8]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 010h]
fld dword ptr [ecx + 8]
fmul dword ptr [eax + 010h]
fsubp st(1), st(0)
fstp dword ptr [edx + 0Ch]
fld dword ptr [eax + 0Ch]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 0Ch]
fsubp st(1), st(0)
fstp dword ptr [edx + 010h]
fld dword ptr [ecx + 014h]
fmul dword ptr [eax + 8]
fadd dword ptr [edx + 8]
fstp dword ptr [edx + 8]
fld dword ptr [ecx + 014h]
fmul dword ptr [eax + 0Ch]
fadd dword ptr [edx + 0Ch]
fstp dword ptr [edx + 0Ch]
fld dword ptr [ecx + 014h]
fmul dword ptr [eax + 010h]
fadd dword ptr [edx + 010h]
fstp dword ptr [edx + 010h]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 8]
fadd dword ptr [edx + 8]
fstp dword ptr [edx + 8]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 0Ch]
fadd dword ptr [edx + 0Ch]
fstp dword ptr [edx + 0Ch]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 010h]
fadd dword ptr [edx + 010h]
fstp dword ptr [edx + 010h]
fld dword ptr [ecx + 018h]
fadd dword ptr [eax + 018h]
fstp dword ptr [edx + 018h]
fld dword ptr [ecx + 01Ch]
fadd dword ptr [eax + 01Ch]
fstp dword ptr [edx + 01Ch]
fld dword ptr [ecx + 020h]
fadd dword ptr [eax + 020h]
fstp dword ptr [edx + 020h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
