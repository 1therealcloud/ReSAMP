.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwCameraForAllSectorsInFrustum:near
extern _RwEngineInstance:byte
extern _WorldSectorRender:near
public _RpWorldRender
.text segment byte public use32 'CODE'
_RpWorldRender:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [esp + 8]
mov ecx, dword ptr [eax]
push esi
push offset _WorldSectorRender
push ecx
call near ptr _RwCameraForAllSectorsInFrustum
add esp, 0Ch
mov eax, esi
pop esi
ret
db 090h
.text ends
end
