.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z19RemoveAllUpgradesCBP8RpAtomicPv:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN7CEntity14DeleteRwObjectEv:near
extern _ZN9CTxdStore9RemoveRefEi:near
public _ZN8CVehicle14DeleteRwObjectEv
public loc_6d6449
.text segment byte public use32 'CODE'
_ZN8CVehicle14DeleteRwObjectEv:
push esi
mov esi, ecx
mov ax, word ptr [esi + 0598h]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
push edi
je short loc_6d6449
movsx eax, ax
push eax
mov dword ptr [esi + 059Ch], 0
call near ptr _ZN9CTxdStore9RemoveRefEi
add esp, 4
mov word ptr [esi + 0598h], 0FFFFh
mov word ptr [esi + 059Ah], 0FFFFh
loc_6d6449:
mov ecx, dword ptr [esi + 018h]
push 0
push offset _Z19RemoveAllUpgradesCBP8RpAtomicPv
push ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 0Ch
lea edi, [esi + 043Ah]
mov ecx, 7
or eax, 0FFFFFFFFh
rep stosd
stosw
pop edi
mov ecx, esi
pop esi
jmp near ptr _ZN7CEntity14DeleteRwObjectEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
