.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _85A8D8__m4
public loc_4a601b
.text segment byte public use32 'CODE'
_85A8D8__m4:
cmp dword ptr [esp + 8], 069h
jge short loc_4a601b
mov byte ptr [ecx + 0Eh], 2
loc_4a601b:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 8]
add ecx, 8
push edx
call dword ptr [eax + 4]
ret 8
db 090h,090h,090h,090h
.text ends
end
