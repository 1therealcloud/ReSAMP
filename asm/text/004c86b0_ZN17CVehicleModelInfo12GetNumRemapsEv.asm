.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CVehicleModelInfo12GetNumRemapsEv
public loc_4c86c0
public loc_4c86cf
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo12GetNumRemapsEv:
add ecx, 02FAh
xor eax, eax
cmp word ptr [ecx], -1
je short loc_4c86cf
mov edi, edi
loc_4c86c0:
cmp eax, 4
jge short loc_4c86cf
add ecx, 2
inc eax
cmp word ptr [ecx], -1
jne short loc_4c86c0
loc_4c86cf:
ret
.text ends
end
