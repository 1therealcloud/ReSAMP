.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97b4c:byte
public _Z24RwTextureSetReadCallBackPFP9RwTexturePKcS2_E
.text segment byte public use32 'CODE'
_Z24RwTextureSetReadCallBackPFP9RwTexturePKcS2_E:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov edx, dword ptr ds:[unk_c97b4c]
mov eax, dword ptr [esp + 4]
mov dword ptr [edx + ecx*1 + 014h], eax
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
