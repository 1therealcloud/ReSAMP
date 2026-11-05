.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_781077
.text segment byte public use32 'CODE'
sub_781077:
fld dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
fmul dword ptr [ecx + 8]
fld dword ptr [esp + 8]
fmul dword ptr [ecx + 4]
fld dword ptr [esp + 8]
fmul dword ptr [ecx]
fstp dword ptr [eax]
fstp dword ptr [eax + 4]
fstp dword ptr [eax + 8]
ret 8
.text ends
end
