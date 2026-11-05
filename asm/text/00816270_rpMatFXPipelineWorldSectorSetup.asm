.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9ab90:byte
public __rpMatFXPipelineWorldSectorSetup
.text segment byte public use32 'CODE'
__rpMatFXPipelineWorldSectorSetup:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9ab90]
mov dword ptr [eax + 07Ch], ecx
ret
db 090h,090h
.text ends
end
