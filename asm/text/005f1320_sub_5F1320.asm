.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5F1320
.text segment byte public use32 'CODE'
_sub_5F1320:
mov eax, dword ptr [esp + 4]
fld dword ptr [esp + 8]
fmul dword ptr [eax]
fstp dword ptr [ecx]
fld dword ptr [esp + 8]
fmul dword ptr [eax + 4]
fstp dword ptr [ecx + 4]
fld dword ptr [esp + 8]
fmul dword ptr [eax + 8]
fstp dword ptr [ecx + 8]
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
