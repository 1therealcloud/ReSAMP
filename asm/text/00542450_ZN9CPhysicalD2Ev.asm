.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CEntryInfoList5FlushEv:near
extern _ZN22CRealTimeShadowManager20ReturnRealTimeShadowEP15CRealTimeShadow:near
extern _ZN7CEntityD2Ev:near
extern _ZTV9CPhysical:byte
extern _eh_handler_542450:near
extern g_realTimeShadowMan:byte
public _ZN9CPhysicalD2Ev
public loc_542490
.text segment byte public use32 'CODE'
_ZN9CPhysicalD2Ev:
push -1
push offset _eh_handler_542450
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV9CPhysical
mov eax, dword ptr [esi + 0134h]
test eax, eax
mov dword ptr [esp + 010h], 1
je short loc_542490
push eax
mov ecx, offset g_realTimeShadowMan
call near ptr _ZN22CRealTimeShadowManager20ReturnRealTimeShadowEP15CRealTimeShadow
loc_542490:
lea ecx, [esi + 0B0h]
mov byte ptr [esp + 010h], 0
call near ptr _ZN14CEntryInfoList5FlushEv
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN7CEntityD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h
.text ends
end
