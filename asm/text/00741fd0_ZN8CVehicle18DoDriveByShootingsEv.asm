.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv:near
extern _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea:near
extern _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf:near
extern _ZN4CPad11GetLookLeftEv:near
extern _ZN4CPad12GetLookRightEv:near
extern _ZN4CPad14GetCarGunFiredEv:near
extern _ZN4CPed10DoGunFlashEib:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CWeapon11FireFromCarEP8CVehiclebb:near
extern _ZN7CWeapon6UpdateEP4CPed:near
extern fZero:byte
extern unk_862cd0:byte
extern unk_b6f057:byte
extern unk_b6f081:byte
extern unk_b6f1a4:byte
extern unk_b6f1a5:byte
extern unk_b6f1a8:byte
public _ZN8CVehicle18DoDriveByShootingsEv
public loc_742078
public loc_742082
public loc_742087
public loc_7420c6
public loc_7420e3
public loc_7420ed
public loc_74212f
public loc_742139
public loc_74214b
public loc_742156
public loc_74215d
public loc_74216d
public loc_74219c
public loc_7421ac
public loc_7421e6
public loc_7421ee
public loc_7421f6
public loc_742219
public loc_74221f
public loc_742232
public loc_742254
public loc_7422a6
public loc_7422a9
public loc_7422c2
public loc_7422d6
public loc_7422ef
public loc_7422f6
public loc_7422f8
.text segment byte public use32 'CODE'
_ZN8CVehicle18DoDriveByShootingsEv:
sub esp, 024h
push esi
push edi
mov edi, ecx
mov esi, dword ptr [edi + 0460h]
test esi, esi
mov dword ptr [esp + 01Ch], edi
mov byte ptr [esp + 010h], 0
mov byte ptr [esp + 0Ch], 0
mov byte ptr [esp + 0Bh], 0
mov byte ptr [esp + 0Ah], 0
je near ptr loc_7422f8
mov ecx, esi
call near ptr _ZN10CPlayerPed29GetPlayerInfoForThisPlayerPedEv
test eax, eax
je near ptr loc_7422f8
mov cl, byte ptr [eax + 0153h]
test cl, cl
je near ptr loc_7422f8
push ebx
push ebp
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
mov ebp, eax
test ebp, ebp
mov dword ptr [esp + 020h], ebp
je near ptr loc_7422f6
movsx eax, byte ptr [esi + 0718h]
imul eax, eax, 01Ch
mov ecx, dword ptr [eax + esi*1 + 05A0h]
lea ebx, [eax + esi*1 + 05A0h]
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
mov ecx, dword ptr [eax + 014h]
add esp, 8
cmp ecx, 4
jne near ptr loc_7422f6
cmp dword ptr [edi + 0594h], 0Ah
mov ecx, ebp
jne short loc_742078
call near ptr _ZN4CPad14GetCarGunFiredEv
db 066h,03Dh,01h,00h ; cmp ax, 1
jne short loc_742087
jmp short loc_742082
loc_742078:
call near ptr _ZN4CPad14GetCarGunFiredEv
test ax, ax
je short loc_742087
loc_742082:
mov byte ptr [esp + 012h], 1
loc_742087:
mov edx, dword ptr [edi]
mov ecx, edi
mov dword ptr [esp + 01Ch], 0
call dword ptr [edx + 0BCh]
test eax, eax
je short loc_7420c6
mov eax, dword ptr [edi]
mov ecx, edi
mov byte ptr [esp + 013h], 1
call dword ptr [eax + 0BCh]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edi, 0CAh
mov ebp, 0CBh
mov dword ptr [esp + 030h], 0CCh
jmp short loc_7420ed
loc_7420c6:
test byte ptr [edi + 0429h], 8
mov dword ptr [esp + 030h], 0BFh
je short loc_7420e3
mov edi, 04Ch
mov ebp, 04Dh
jmp short loc_7420ed
loc_7420e3:
mov edi, 04Ah
mov ebp, 04Bh
loc_7420ed:
push 0
mov ecx, ebx
call near ptr _ZN7CWeapon6UpdateEP4CPed
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov cx, word ptr [eax + unk_b6f1a8]
cmp cx, 1
je short loc_742139
mov dl, byte ptr ds:[unk_b6f057]
test dl, dl
jne short loc_742139
cmp cx, 031h
je short loc_742139
mov cl, byte ptr [eax + unk_b6f1a4]
test cl, cl
je short loc_74212f
mov byte ptr [esp + 018h], 1
loc_74212f:
mov cl, byte ptr [eax + unk_b6f1a5]
test cl, cl
jmp short loc_742156
loc_742139:
mov ecx, dword ptr [esp + 020h]
call near ptr _ZN4CPad11GetLookLeftEv
test al, al
je short loc_74214b
mov byte ptr [esp + 018h], 1
loc_74214b:
mov ecx, dword ptr [esp + 020h]
call near ptr _ZN4CPad12GetLookRightEv
test al, al
loc_742156:
je short loc_74215d
mov byte ptr [esp + 014h], 1
loc_74215d:
mov al, byte ptr [esp + 013h]
test al, al
je short loc_74219c
mov cl, byte ptr [esp + 012h]
test cl, cl
jne short loc_7421ac
loc_74216d:
mov eax, dword ptr [ebx + 0Ch]
test eax, eax
je near ptr loc_7422a9
mov ecx, dword ptr [ebx]
push 1
push ecx
call near ptr _ZN11CWeaponInfo13GetWeaponInfoE11eWeaponTypea
movsx eax, word ptr [eax + 020h]
mov ecx, dword ptr [ebx + 0Ch]
add esp, 8
cmp ecx, eax
jae near ptr loc_7422a6
mov dword ptr [ebx + 8], ecx
jmp near ptr loc_7422a9
loc_74219c:
mov cl, byte ptr [esp + 018h]
test cl, cl
jne short loc_7421ac
mov cl, byte ptr [esp + 014h]
test cl, cl
je short loc_74216d
loc_7421ac:
mov ecx, dword ptr [ebx + 0Ch]
test ecx, ecx
jle short loc_74216d
mov cl, byte ptr [esp + 018h]
test cl, cl
jne short loc_7421f6
mov cl, byte ptr [esp + 014h]
test cl, cl
je short loc_7421ee
mov edx, dword ptr [esi + 018h]
push ebp
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
je short loc_7421e6
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_742232
loc_7421e6:
push 041800000h
push ebp
jmp short loc_74221f
loc_7421ee:
test al, al
je short loc_742254
mov edi, dword ptr [esp + 030h]
loc_7421f6:
mov edx, dword ptr [esi + 018h]
push edi
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, eax
add esp, 8
test ecx, ecx
je short loc_742219
fld dword ptr [ecx + 01Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_742232
loc_742219:
push 041800000h
push edi
loc_74221f:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esi + 018h]
push eax
push ecx
call near ptr _ZN12CAnimManager14BlendAnimationEP7RpClump12AssocGroupId11AnimationIdf
add esp, 010h
mov ecx, eax
loc_742232:
test ecx, ecx
je short loc_742254
test byte ptr [ecx + 02Eh], 1
jne near ptr loc_7422f6
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_862cd0]
fnstsw ax
test ah, 041h
jne near ptr loc_7422f6
loc_742254:
mov al, byte ptr [esp + 012h]
test al, al
je near ptr loc_7422f6
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp edx, dword ptr [ebx + 010h]
jbe near ptr loc_7422f6
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 024h]
push eax
push ecx
push edx
mov ecx, ebx
call near ptr _ZN7CWeapon11FireFromCarEP8CVehiclebb
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
push 0
add eax, 046h
push 0FAh
mov ecx, esi
mov dword ptr [ebx + 010h], eax
call near ptr _ZN4CPed10DoGunFlashEib
pop ebp
pop ebx
pop edi
pop esi
add esp, 024h
ret
loc_7422a6:
mov dword ptr [ebx + 8], eax
loc_7422a9:
mov edx, dword ptr [esi + 018h]
push edi
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
mov edi, 0C1000000h
je short loc_7422c2
mov dword ptr [eax + 01Ch], edi
loc_7422c2:
mov eax, dword ptr [esi + 018h]
push ebp
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
test eax, eax
je short loc_7422d6
mov dword ptr [eax + 01Ch], edi
loc_7422d6:
mov cl, byte ptr [esp + 013h]
test cl, cl
je short loc_7422ef
mov ecx, dword ptr [esp + 030h]
mov edx, dword ptr [esi + 018h]
push ecx
push edx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
loc_7422ef:
test eax, eax
je short loc_7422f6
mov dword ptr [eax + 01Ch], edi
loc_7422f6:
pop ebp
pop ebx
loc_7422f8:
pop edi
pop esi
add esp, 024h
ret
db 090h,090h
.text ends
end
