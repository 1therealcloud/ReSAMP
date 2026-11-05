.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97b4c:byte
public _RwTextureGenerateMipmapName
public loc_7f3abd
.text segment byte public use32 'CODE'
_RwTextureGenerateMipmapName:
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c97b4c]
mov eax, dword ptr [ecx + eax*1 + 030h]
test eax, eax
je short loc_7f3abd
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 0Ch], ecx
jmp eax
loc_7f3abd:
xor eax, eax
ret
.text ends
end
