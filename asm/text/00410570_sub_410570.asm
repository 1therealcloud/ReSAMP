.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_410570
public loc_410582
.text segment byte public use32 'CODE'
_sub_410570:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_410582
xor eax, eax
ret 4
loc_410582:
mov edx, dword ptr [ecx]
imul eax, eax, 02Ch
add eax, edx
ret 4
db 090h,090h,090h,090h
.text ends
end
