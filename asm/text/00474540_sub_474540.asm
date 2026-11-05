.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_474540
.text segment byte public use32 'CODE'
_sub_474540:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
