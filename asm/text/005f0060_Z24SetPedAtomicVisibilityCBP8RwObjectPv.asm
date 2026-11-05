.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z24SetPedAtomicVisibilityCBP8RwObjectPv
public loc_5f0070
.text segment byte public use32 'CODE'
_Z24SetPedAtomicVisibilityCBP8RwObjectPv:
mov eax, dword ptr [esp + 8]
test eax, eax
mov eax, dword ptr [esp + 4]
jne short loc_5f0070
mov byte ptr [eax + 2], 0
loc_5f0070:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
