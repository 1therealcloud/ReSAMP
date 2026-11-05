.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c97c4c:byte
public _RwD3D9EngineSetMultiThreadSafe
.text segment byte public use32 'CODE'
_RwD3D9EngineSetMultiThreadSafe:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_c97c4c], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
