.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceableD2Ev:near
extern _ZN7CEntity14DeleteRwObjectEv:near
extern _ZN7CEntity17ResolveReferencesEv:near
extern _ZTV7CEntity:byte
extern _eh_handler_535e90:near
public _ZN7CEntityD2Ev
public loc_535ec5
.text segment byte public use32 'CODE'
_ZN7CEntityD2Ev:
push -1
push offset _eh_handler_535e90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV7CEntity
mov eax, dword ptr [esi + 030h]
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_535ec5
dec byte ptr [eax + 034h]
loc_535ec5:
mov ecx, esi
call near ptr _ZN7CEntity14DeleteRwObjectEv
mov ecx, esi
call near ptr _ZN7CEntity17ResolveReferencesEv
mov ecx, esi
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN10CPlaceableD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
