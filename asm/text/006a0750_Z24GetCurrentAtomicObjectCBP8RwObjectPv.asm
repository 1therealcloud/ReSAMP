.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _Z24GetCurrentAtomicObjectCBP8RwObjectPv
public loc_6a0760
.text segment byte public use32 'CODE'
_Z24GetCurrentAtomicObjectCBP8RwObjectPv:
mov eax, dword ptr [esp + 4]
test byte ptr [eax + 2], 4
je short loc_6a0760
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
loc_6a0760:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
