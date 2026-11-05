.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpBuildMeshGenerateDefaultTriStrip:near
extern unk_8d6388:byte
extern unk_8d638c:byte
public _RpMeshSetTriStripMethod
public loc_75d4dc
.text segment byte public use32 'CODE'
_RpMeshSetTriStripMethod:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_75d4dc
mov dword ptr ds:[unk_8d6388], eax
mov eax, dword ptr [esp + 8]
mov dword ptr ds:[unk_8d638c], eax
mov eax, 1
ret
loc_75d4dc:
mov dword ptr ds:[unk_8d6388], offset _RpBuildMeshGenerateDefaultTriStrip
mov dword ptr ds:[unk_8d638c], 0
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
