.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4AA010
.text segment byte public use32 'CODE'
_sub_4AA010:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 4]
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fsub dword ptr [eax + 0Ch]
ret 4
db 090h,090h
.text ends
end
