.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxPipelineClusterSetCreationAttributes
public loc_8056d2
.text segment byte public use32 'CODE'
_RxPipelineClusterSetCreationAttributes:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
test eax, eax
je short loc_8056d2
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax + 4], ecx
ret
loc_8056d2:
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
