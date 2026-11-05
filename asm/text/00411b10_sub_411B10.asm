.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_411B10
public loc_411b1d
.text segment byte public use32 'CODE'
_sub_411B10:
test byte ptr [ecx + 7], 2
je short loc_411b1d
mov eax, dword ptr [ecx + 018h]
mov eax, dword ptr [eax - 4]
ret
loc_411b1d:
xor eax, eax
ret
.text ends
end
