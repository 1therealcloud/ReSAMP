.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _FreeListsEnabled:byte
public _Z17_rwFreeListEnablei
.text segment byte public use32 'CODE'
_Z17_rwFreeListEnablei:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_FreeListsEnabled], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
