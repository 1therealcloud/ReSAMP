.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN17CVehicleModelInfo8AddRemapEPKc
public loc_4c86e0
public loc_4c86ef
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo8AddRemapEPKc:
lea edx, [ecx + 02FAh]
xor eax, eax
cmp word ptr [edx], -1
je short loc_4c86ef
mov edi, edi
loc_4c86e0:
cmp eax, 4
jge short loc_4c86ef
add edx, 2
inc eax
cmp word ptr [edx], -1
jne short loc_4c86e0
loc_4c86ef:
mov dx, word ptr [esp + 4]
mov word ptr [ecx + eax*2 + 02FAh], dx
ret 4
db 090h
.text ends
end
