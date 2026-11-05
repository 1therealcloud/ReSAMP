.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming20ms_rwObjectInstancesE:byte
extern unk_8e48a0:byte
public _ZN10CStreaming19StartRenderEntitiesEv
.text segment byte public use32 'CODE'
_ZN10CStreaming19StartRenderEntitiesEv:
mov dword ptr ds:[unk_8e48a0], offset _ZN10CStreaming20ms_rwObjectInstancesE
ret
db 090h,090h,090h,090h,090h
.text ends
end
