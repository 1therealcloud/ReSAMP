.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwFrameListDirtyListUpdate:byte
public _RwFrameListSetAutoUpdate
.text segment byte public use32 'CODE'
_RwFrameListSetAutoUpdate:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[__rwFrameListDirtyListUpdate], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
