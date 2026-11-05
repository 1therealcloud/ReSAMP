.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_41BE40
public loc_41be4d
.text segment byte public use32 'CODE'
_sub_41BE40:
mov eax, dword ptr [ecx + 0480h]
test eax, eax
je short loc_41be4d
mov eax, dword ptr [eax]
ret
loc_41be4d:
xor eax, eax
ret
.text ends
end
