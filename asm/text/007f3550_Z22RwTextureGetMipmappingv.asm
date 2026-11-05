.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97b4c:byte
public _Z22RwTextureGetMipmappingv
.text segment byte public use32 'CODE'
_Z22RwTextureGetMipmappingv:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
mov eax, dword ptr [ecx + eax*1 + 01Ch]
ret
.text ends
end
