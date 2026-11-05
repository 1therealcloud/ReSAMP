.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c978c4:byte
public __rpSkinPipelinesAttach
.text segment byte public use32 'CODE'
__rpSkinPipelinesAttach:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c978c4]
mov dword ptr [eax + 06Ch], ecx
ret
db 090h,090h
.text ends
end
