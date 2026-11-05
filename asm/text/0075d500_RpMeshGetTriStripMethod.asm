.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8d6388:byte
extern unk_8d638c:byte
public _RpMeshGetTriStripMethod
public loc_75d510
public loc_75d520
.text segment byte public use32 'CODE'
_RpMeshGetTriStripMethod:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_75d510
mov ecx, dword ptr ds:[unk_8d6388]
mov dword ptr [eax], ecx
loc_75d510:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_75d520
mov edx, dword ptr ds:[unk_8d638c]
mov dword ptr [eax], edx
loc_75d520:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
