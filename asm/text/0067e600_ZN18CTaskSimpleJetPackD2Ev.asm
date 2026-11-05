.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z14RpClumpDestroyP7RpClump:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN14CBaseModelInfo9RemoveRefEv:near
extern _ZN18CVisibilityPlugins17GetClumpModelInfoEP7RpClump:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV18CTaskSimpleJetPack:byte
extern _eh_handler_67e600:near
public _ZN18CTaskSimpleJetPackD2Ev
public loc_67e678
public loc_67e687
public loc_67e696
public loc_67e6a5
public loc_67e6b5
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPackD2Ev:
push -1
push offset _eh_handler_67e600
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push esi
mov esi, ecx
mov dword ptr [esp + 8], esi
mov dword ptr [esi], offset _ZTV18CTaskSimpleJetPack
mov eax, dword ptr [esi + 040h]
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 014h], ebx
je short loc_67e687
push eax
call near ptr _ZN18CVisibilityPlugins17GetClumpModelInfoEP7RpClump
add esp, 4
mov ecx, eax
call near ptr _ZN14CBaseModelInfo9RemoveRefEv
mov eax, dword ptr [esi + 040h]
push eax
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
cmp eax, ebx
je short loc_67e678
mov eax, dword ptr [eax + 018h]
push eax
call near ptr RpSkinGeometryGetSkin
add esp, 4
cmp eax, ebx
setne al
db 03Ah,0C3h ; cmp al, bl
je short loc_67e678
mov ecx, dword ptr [esi + 040h]
push ebx
push offset _Z26AtomicRemoveAnimFromSkinCBP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
loc_67e678:
mov edx, dword ptr [esi + 040h]
push edx
call near ptr _Z14RpClumpDestroyP7RpClump
add esp, 4
mov dword ptr [esi + 040h], ebx
loc_67e687:
mov ecx, dword ptr [esi + 064h]
cmp ecx, ebx
je short loc_67e696
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 064h], ebx
loc_67e696:
mov ecx, dword ptr [esi + 068h]
cmp ecx, ebx
je short loc_67e6a5
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 068h], ebx
loc_67e6a5:
mov ecx, dword ptr [esi + 060h]
cmp ecx, ebx
lea eax, [esi + 060h]
je short loc_67e6b5
push eax
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_67e6b5:
mov ecx, esi
mov dword ptr [esp + 014h], 0FFFFFFFFh
call near ptr _ZN11CTaskSimpleD2Ev
mov ecx, dword ptr [esp + 0Ch]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
