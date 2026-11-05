.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17_rwResourcesPurgev:near
public _Z18RwRasterShowRasterP8RwRasterPvj
.text segment byte public use32 'CODE'
_Z18RwRasterShowRasterP8RwRasterPvj:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
push edi
mov esi, dword ptr [eax + 098h]
call near ptr _Z17_rwResourcesPurgev
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 0Ch]
push ecx
push edx
push edi
call esi
add esp, 0Ch
neg eax
sbb eax, eax
and eax, edi
pop edi
pop esi
ret
db 090h
.text ends
end
