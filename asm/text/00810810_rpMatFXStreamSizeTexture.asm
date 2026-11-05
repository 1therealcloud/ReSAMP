.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwTextureStreamGetSize:near
public __rpMatFXStreamSizeTexture
public loc_810829
.text segment byte public use32 'CODE'
__rpMatFXStreamSizeTexture:
mov ecx, dword ptr [esp + 4]
mov eax, 4
test ecx, ecx
je short loc_810829
push ecx
call near ptr _RwTextureStreamGetSize
add esp, 4
add eax, 010h
loc_810829:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
