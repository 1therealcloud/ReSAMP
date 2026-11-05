.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpUVAnimLinearKeyFrameBlend
.text segment byte public use32 'CODE'
_RpUVAnimLinearKeyFrameBlend:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
fld dword ptr [edx + 8]
fsub dword ptr [eax + 8]
fmul dword ptr [esp + 010h]
fadd dword ptr [eax + 8]
fstp dword ptr [ecx + 8]
fld dword ptr [edx + 0Ch]
fsub dword ptr [eax + 0Ch]
fmul dword ptr [esp + 010h]
fadd dword ptr [eax + 0Ch]
fstp dword ptr [ecx + 0Ch]
fld dword ptr [edx + 010h]
fsub dword ptr [eax + 010h]
fmul dword ptr [esp + 010h]
fadd dword ptr [eax + 010h]
fstp dword ptr [ecx + 010h]
fld dword ptr [edx + 014h]
fsub dword ptr [eax + 014h]
fmul dword ptr [esp + 010h]
fadd dword ptr [eax + 014h]
fstp dword ptr [ecx + 014h]
fld dword ptr [edx + 018h]
fsub dword ptr [eax + 018h]
fmul dword ptr [esp + 010h]
fadd dword ptr [eax + 018h]
fstp dword ptr [ecx + 018h]
fld dword ptr [edx + 01Ch]
fsub dword ptr [eax + 01Ch]
fmul dword ptr [esp + 010h]
fadd dword ptr [eax + 01Ch]
fstp dword ptr [ecx + 01Ch]
ret
db 090h,090h,090h
.text ends
end
