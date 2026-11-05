.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public GetBoatAtomicObjectCB
public loc_6f00e0
.text segment byte public use32 'CODE'
GetBoatAtomicObjectCB:
mov eax, dword ptr [esp + 4]
test byte ptr [eax + 2], 4
je short loc_6f00e0
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx], eax
loc_6f00e0:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
