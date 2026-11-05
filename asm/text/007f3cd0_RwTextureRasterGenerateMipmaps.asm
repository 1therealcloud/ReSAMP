.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern unk_c97b4c:byte
public _RwTextureRasterGenerateMipmaps
.text segment byte public use32 'CODE'
_RwTextureRasterGenerateMipmaps:
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
mov eax, dword ptr ds:[unk_c97b4c]
push ecx
call dword ptr [eax + edx*1 + 02Ch]
add esp, 8
neg eax
sbb eax, eax
neg eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
