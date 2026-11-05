.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation
public loc_4d6abf
.text segment byte public use32 'CODE'
_Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 4]
test eax, eax
je short loc_4d6abf
add eax, -4
ret
loc_4d6abf:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
