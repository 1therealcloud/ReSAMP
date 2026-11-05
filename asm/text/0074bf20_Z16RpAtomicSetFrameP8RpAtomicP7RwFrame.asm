.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z25_rwObjectHasFrameSetFramePvP7RwFrame:near
public _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
.text segment byte public use32 'CODE'
_Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:
mov eax, dword ptr [esp + 8]
push esi
mov esi, dword ptr [esp + 8]
push eax
push esi
call near ptr _Z25_rwObjectHasFrameSetFramePvP7RwFrame
mov al, byte ptr [esi + 3]
add esp, 8
or al, 1
mov byte ptr [esi + 3], al
mov eax, esi
pop esi
ret
db 090h
.text ends
end
