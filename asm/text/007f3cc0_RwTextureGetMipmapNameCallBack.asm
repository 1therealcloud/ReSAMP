.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97b4c:byte
public _RwTextureGetMipmapNameCallBack
.text segment byte public use32 'CODE'
_RwTextureGetMipmapNameCallBack:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
mov eax, dword ptr [ecx + eax*1 + 030h]
ret
.text ends
end
