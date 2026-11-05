.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxPipelineClusterGetCreationAttributes
public loc_8056be
.text segment byte public use32 'CODE'
_RxPipelineClusterGetCreationAttributes:
mov ecx, dword ptr [esp + 4]
or eax, 0FFFFFFFFh
test ecx, ecx
je short loc_8056be
mov eax, dword ptr [ecx + 4]
loc_8056be:
ret
db 090h
.text ends
end
