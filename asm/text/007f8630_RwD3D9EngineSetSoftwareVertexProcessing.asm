.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c97c50:byte
public _RwD3D9EngineSetSoftwareVertexProcessing
.text segment byte public use32 'CODE'
_RwD3D9EngineSetSoftwareVertexProcessing:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[unk_c97c50], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
