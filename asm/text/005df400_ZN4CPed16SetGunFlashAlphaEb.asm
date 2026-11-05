.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14GetFirstObjectP7RwFrame:near
extern _ZN4CPed21m_sGunFlashBlendStartE:byte
extern _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici:near
extern __ftol2:near
extern sniperZoomValue:byte
extern unk_8d21dc:byte
public _ZN4CPed16SetGunFlashAlphaEb
public loc_5df416
public loc_5df41d
public loc_5df443
public loc_5df486
public loc_5df492
public loc_5df4a0
public loc_5df4be
public loc_5df4d1
.text segment byte public use32 'CODE'
_ZN4CPed16SetGunFlashAlphaEb:
push ebx
mov bl, byte ptr [esp + 8]
test bl, bl
push ebp
push esi
mov esi, ecx
je short loc_5df416
mov bp, word ptr [esi + 0508h]
jmp short loc_5df41d
loc_5df416:
mov bp, word ptr [esi + 0504h]
loc_5df41d:
mov eax, dword ptr [esi + 04F8h]
test eax, eax
je near ptr loc_5df4d1
cmp word ptr [esi + 0504h], 0
jge short loc_5df443
cmp word ptr [esi + 0508h], 0
jl near ptr loc_5df4d1
loc_5df443:
push edi
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
mov edi, eax
add esp, 4
test edi, edi
je short loc_5df4a0
movzx ecx, word ptr ds:[_ZN4CPed21m_sGunFlashBlendStartE]
movsx eax, bp
imul eax, dword ptr ds:[unk_8d21dc]
cdq
idiv ecx
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fld dword ptr ds:[sniperZoomValue]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_5df486
fstp st(0)
fld dword ptr ds:[sniperZoomValue]
loc_5df486:
call near ptr __ftol2
test bp, bp
jg short loc_5df492
xor eax, eax
loc_5df492:
push eax
push edi
call near ptr _ZN8CVehicle23SetComponentAtomicAlphaEP8RpAtomici
add esp, 8
mov byte ptr [edi + 2], 4
loc_5df4a0:
test bl, bl
pop edi
jne short loc_5df4be
cmp word ptr [esi + 0504h], 0
jne short loc_5df4d1
mov word ptr [esi + 0504h], 0FFFFh
pop esi
pop ebp
pop ebx
ret 4
loc_5df4be:
cmp word ptr [esi + 0508h], 0
jne short loc_5df4d1
mov word ptr [esi + 0508h], 0FFFFh
loc_5df4d1:
pop esi
pop ebp
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
