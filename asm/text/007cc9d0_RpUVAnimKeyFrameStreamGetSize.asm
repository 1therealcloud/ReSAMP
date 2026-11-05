.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpUVAnimCustomDataStreamGetSize:near
public _RpUVAnimKeyFrameStreamGetSize
.text segment byte public use32 'CODE'
_RpUVAnimKeyFrameStreamGetSize:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 014h]
push eax
call near ptr __rpUVAnimCustomDataStreamGetSize
mov ecx, eax
mov eax, dword ptr [esi + 4]
add esp, 4
add ecx, 4
shl eax, 5
add eax, ecx
pop esi
ret
.text ends
end
