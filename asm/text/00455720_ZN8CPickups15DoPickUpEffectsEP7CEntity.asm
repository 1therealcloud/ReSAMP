.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?pickupTypeData:byte
extern ?unusedPickupGxtArray:byte
extern MI_PICKUP_ADRENALINE:byte
extern MI_PICKUP_BODYARMOUR:byte
extern MI_PICKUP_BONUS:byte
extern MI_PICKUP_BRIBE:byte
extern MI_PICKUP_CAMERA:byte
extern MI_PICKUP_CLOTHES:byte
extern MI_PICKUP_HEALTH:byte
extern MI_PICKUP_INFO:byte
extern MI_PICKUP_KILLFRENZY:byte
extern MI_PICKUP_PROPERTY:byte
extern MI_PICKUP_PROPERTY_FORSALE:byte
extern MI_PICKUP_REVENUE:byte
extern MI_PICKUP_SAVEGAME:byte
extern TheText:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN12CPostEffects16IsVisionFXActiveEv:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CPickup22FindStringForTextIndexEi:near
extern _ZN7CPickup23PickUpShouldBeInvisibleEv:near
extern _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb:near
extern _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb:near
extern _ZN8CPickups11NumMessagesE:byte
extern _ZN8CPickups14WeaponForModelEi:near
extern _ZN8CPickups23FindPickUpForThisObjectEP7CObject:near
extern _ZN8CPickups9aMessagesE:byte
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern sniperZoomValue:byte
extern unk_858b14:byte
extern unk_858c54:byte
extern unk_858cb0:byte
extern unk_858cc8:byte
extern unk_858f08:byte
extern unk_859030:byte
extern unk_859b0c:byte
extern unk_859b50:byte
extern unk_859b54:byte
extern unk_859b58:byte
extern unk_859b5c:byte
extern unk_859b60:byte
extern unk_8a5fb1:byte
extern unk_8a5fb2:byte
extern unk_978684:byte
extern unk_978688:byte
extern unk_97868c:byte
extern unk_978690:byte
extern unk_978694:byte
extern unk_978695:byte
extern unk_978696:byte
extern unk_978697:byte
extern unk_978698:byte
extern unk_978699:byte
extern unk_97869c:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
public _ZN8CPickups15DoPickUpEffectsEP7CEntity
public loc_455777
public loc_455793
public loc_4557df
public loc_455804
public loc_455858
public loc_455873
public loc_455879
public loc_4558b0
public loc_455916
public loc_45593b
public loc_455943
public loc_455964
public loc_45597b
public loc_45597f
public loc_45598c
public loc_45599d
public loc_4559a1
public loc_4559ab
public loc_4559b4
public loc_4559be
public loc_4559c5
public loc_4559cf
public loc_455a24
public loc_455a34
public loc_455a45
public loc_455b2e
public loc_455b30
public loc_455b9b
public loc_455be8
public loc_455bf2
public loc_455bfa
public loc_455c07
public loc_455c46
public loc_455c4a
public loc_455c6e
public loc_455c72
public loc_455c8f
public loc_455cb4
public loc_455cd0
public loc_455d08
public loc_455d29
public loc_455d4b
public loc_455d69
public loc_455d8f
public loc_455db1
public loc_455dcf
public loc_455ded
public loc_455e0b
public loc_455e15
.text segment byte public use32 'CODE'
_ZN8CPickups15DoPickUpEffectsEP7CEntity:
sub esp, 028h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 038h]
push edi
push esi
call near ptr _ZN8CPickups23FindPickUpForThisObjectEP7CObject
movzx ecx, word ptr ds:[MI_PICKUP_CAMERA]
movsx edx, word ptr [esi + 022h]
add esp, 4
cmp edx, ecx
mov dword ptr [esp + 01Ch], eax
mov ebx, 02000000h
jne near ptr loc_455858
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 02Eh
jne short loc_455777
mov eax, dword ptr [esi + 0140h]
and eax, 0FDFFFFFFh
jmp near ptr loc_455873
loc_455777:
or dword ptr [esi + 0140h], ebx
cmp byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE], 5
jb short loc_455793
call near ptr _ZN12CPostEffects16IsVisionFXActiveEv
test al, al
je near ptr loc_455879
loc_455793:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 03Ch], eax
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859b60]
call near ptr __ftol2
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov edi, 064h
and ecx, 01FFFh
sub edi, eax
test ecx, ecx
mov dword ptr [esp + 018h], ecx
fild dword ptr [esp + 018h]
mov dword ptr [esp + 03Ch], edi
jge short loc_4557df
fadd dword ptr ds:[unk_858c54]
loc_4557df:
fmul dword ptr ds:[unk_859b5c]
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ebp, [eax + 030h]
fsin
fadd dword ptr ds:[unk_859b58]
fmul dword ptr ds:[unk_859b54]
fstp dword ptr [esp + 018h]
jne short loc_455804
lea ebp, [esi + 4]
loc_455804:
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858cb0]
call near ptr __ftol2
push 0
push 0
push 041700000h
push 0
mov edx, dword ptr [esp + 028h]
push 03FC00000h
push 0
push 0
push 0
push 0
push 0
push 0
push 1
push 042C80000h
push edx
push ebp
push 0FFh
push eax
push eax
push edi
lea eax, [esp + 085h]
push 0
push eax
call near ptr _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffhhhhhfbfbfbb
add esp, 054h
jmp short loc_455879
loc_455858:
mov ecx, eax
call near ptr _ZN7CPickup23PickUpShouldBeInvisibleEv
mov edi, dword ptr [esi + 0140h]
movzx ecx, al
shl ecx, 019h
xor ecx, edi
and ecx, ebx
mov eax, edi
xor eax, ecx
loc_455873:
mov dword ptr [esi + 0140h], eax
loc_455879:
test dword ptr [esi + 0140h], ebx
jne near ptr loc_455e15
movsx eax, word ptr [esi + 022h]
movzx edx, word ptr ds:[MI_PICKUP_ADRENALINE]
cmp eax, edx
je near ptr loc_45593b
movzx ecx, word ptr ds:[MI_PICKUP_BODYARMOUR]
cmp eax, ecx
jne short loc_4558b0
mov dword ptr [esp + 03Ch], 030h
jmp near ptr loc_455943
loc_4558b0:
movzx edx, word ptr ds:[MI_PICKUP_BRIBE]
cmp eax, edx
je near ptr loc_455943
movzx ecx, word ptr ds:[MI_PICKUP_INFO]
cmp eax, ecx
je short loc_455943
movzx edx, word ptr ds:[MI_PICKUP_KILLFRENZY]
cmp eax, edx
je short loc_455943
movzx ecx, word ptr ds:[MI_PICKUP_HEALTH]
cmp eax, ecx
je short loc_45593b
movzx edx, word ptr ds:[MI_PICKUP_BONUS]
cmp eax, edx
je short loc_45593b
movzx ecx, word ptr ds:[MI_PICKUP_PROPERTY]
cmp eax, ecx
je short loc_455943
movzx edx, word ptr ds:[MI_PICKUP_PROPERTY_FORSALE]
cmp eax, edx
je short loc_45593b
movzx ecx, word ptr ds:[MI_PICKUP_REVENUE]
cmp eax, ecx
jne short loc_455916
mov dword ptr [esp + 03Ch], 035h
jmp short loc_455943
loc_455916:
movzx edx, word ptr ds:[MI_PICKUP_SAVEGAME]
cmp eax, edx
je short loc_455943
movzx ecx, word ptr ds:[MI_PICKUP_CLOTHES]
cmp eax, ecx
je short loc_45593b
push eax
call near ptr _ZN8CPickups14WeaponForModelEi
add esp, 4
mov dword ptr [esp + 03Ch], eax
jmp short loc_455943
loc_45593b:
mov dword ptr [esp + 03Ch], 02Fh
loc_455943:
test byte ptr [esi + 0140h], 0Ch
jne short loc_455964
mov al, byte ptr [esi + 013Dh]
test al, al
jne short loc_455964
cmp word ptr [esi + 013Eh], 0
je near ptr loc_455c07
loc_455964:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
mov edx, offset unk_b6f02c
je short loc_45597b
lea ecx, [eax + 030h]
mov dword ptr [esp + 014h], ecx
jmp short loc_45597f
loc_45597b:
mov dword ptr [esp + 014h], edx
loc_45597f:
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_45598c
lea edi, [esi + 4]
loc_45598c:
test eax, eax
mov dword ptr [esp + 018h], edi
je short loc_45599d
lea edi, [eax + 030h]
mov dword ptr [esp + 010h], edi
jmp short loc_4559a1
loc_45599d:
mov dword ptr [esp + 010h], edx
loc_4559a1:
test ecx, ecx
lea ebx, [ecx + 030h]
jne short loc_4559ab
lea ebx, [esi + 4]
loc_4559ab:
test eax, eax
lea ebp, [eax + 030h]
jne short loc_4559b4
mov ebp, edx
loc_4559b4:
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_4559be
lea edi, [esi + 4]
loc_4559be:
test eax, eax
je short loc_4559c5
lea edx, [eax + 030h]
loc_4559c5:
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_4559cf
lea eax, [esi + 4]
loc_4559cf:
fld dword ptr [edx + 4]
mov edx, dword ptr [esp + 010h]
fsub dword ptr [eax + 4]
mov eax, dword ptr [esp + 014h]
fld dword ptr [ebp + 4]
fsub dword ptr [edi + 4]
fmulp st(1), st(0)
fld dword ptr [edx]
mov edx, dword ptr [esp + 018h]
fsub dword ptr [ebx]
fld dword ptr [eax]
fsub dword ptr [edx]
fmulp st(1), st(0)
faddp st(1), st(0)
fsqrt
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_859030]
fnstsw ax
test ah, 5
jp near ptr loc_455c07
cmp word ptr ds:[_ZN8CPickups11NumMessagesE], 010h
jae near ptr loc_455c07
test ecx, ecx
lea eax, [ecx + 030h]
jne short loc_455a24
lea eax, [esi + 4]
loc_455a24:
test ecx, ecx
mov eax, dword ptr [eax]
mov dword ptr [esp + 020h], eax
lea eax, [ecx + 030h]
jne short loc_455a34
lea eax, [esi + 4]
loc_455a34:
test ecx, ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 024h], edx
lea eax, [ecx + 030h]
jne short loc_455a45
lea eax, [esi + 4]
loc_455a45:
fld dword ptr [eax + 8]
push 1
fadd dword ptr ds:[unk_858cb0]
push 1
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 024h]
fstp dword ptr [esp + 034h]
push ecx
lea edx, [esp + 03Ch]
push edx
lea eax, [esp + 034h]
push eax
call near ptr _ZN7CSprite15CalcScreenCoorsERK5RwV3dPS0_PfS4_bb
add esp, 018h
test al, al
je near ptr loc_455c07
mov cx, word ptr ds:[_ZN8CPickups11NumMessagesE]
mov edx, dword ptr [esp + 02Ch]
movzx eax, cx
lea eax, [eax + eax*8]
shl eax, 2
mov dword ptr [eax + _ZN8CPickups9aMessagesE], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [eax + unk_978684], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + unk_97868c], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [eax + unk_978690], edx
movzx eax, cx
lea edi, [eax + eax*8]
movsx eax, word ptr [esi + 022h]
push eax
shl edi, 2
call near ptr _ZN8CPickups14WeaponForModelEi
mov dword ptr [edi + unk_978688], eax
fld dword ptr [esp + 014h]
movsx eax, word ptr [esp + 040h]
fmul dword ptr ds:[unk_859b50]
shl eax, 3
mov cl, byte ptr [eax + ?pickupTypeData]
fsubr dword ptr ds:[fOne]
mov dl, byte ptr [eax + unk_8a5fb1]
mov al, byte ptr [eax + unk_8a5fb2]
mov byte ptr [edi + unk_978694], cl
mov byte ptr [edi + unk_978695], dl
fmul dword ptr ds:[sniperZoomValue]
add esp, 4
mov byte ptr [edi + unk_978696], al
call near ptr __ftol2
mov byte ptr [edi + unk_978697], al
test byte ptr [esi + 0140h], 8
mov al, byte ptr [edi + unk_978698]
je short loc_455b2e
or al, 1
jmp short loc_455b30
loc_455b2e:
and al, 0FEh
loc_455b30:
mov byte ptr [edi + unk_978698], al
mov cl, byte ptr [esi + 013Dh]
mov byte ptr [edi + unk_978699], cl
movzx eax, word ptr [esi + 013Eh]
movzx ecx, word ptr ds:[MI_PICKUP_PROPERTY]
lea edx, [eax + eax*4]
mov dword ptr [edi + unk_97869c], edx
movsx eax, word ptr [esi + 022h]
cmp eax, ecx
jne short loc_455b9b
movzx eax, word ptr ds:[_ZN8CPickups11NumMessagesE]
lea edi, [eax + eax*8]
push esi
shl edi, 2
call near ptr _ZN8CPickups23FindPickUpForThisObjectEP7CObject
xor edx, edx
mov dl, byte ptr [eax + 01Dh]
shr edx, 4
and edx, 7
push edx
call near ptr _ZN7CPickup22FindStringForTextIndexEi
add esp, 8
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov dword ptr [edi + ?unusedPickupGxtArray], eax
jmp short loc_455bf2
loc_455b9b:
movzx ecx, word ptr ds:[MI_PICKUP_PROPERTY_FORSALE]
cmp eax, ecx
jne short loc_455be8
movzx eax, word ptr ds:[_ZN8CPickups11NumMessagesE]
lea edi, [eax + eax*8]
push esi
shl edi, 2
call near ptr _ZN8CPickups23FindPickUpForThisObjectEP7CObject
xor edx, edx
mov dl, byte ptr [eax + 01Dh]
shr edx, 4
and edx, 7
push edx
call near ptr _ZN7CPickup22FindStringForTextIndexEi
add esp, 8
push eax
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
mov dword ptr [edi + ?unusedPickupGxtArray], eax
mov al, byte ptr [edi + unk_978698]
or al, 2
jmp short loc_455bfa
loc_455be8:
mov dword ptr [edi + ?unusedPickupGxtArray], 0
loc_455bf2:
mov al, byte ptr [edi + unk_978698]
and al, 0FDh
loc_455bfa:
inc word ptr ds:[_ZN8CPickups11NumMessagesE]
mov byte ptr [edi + unk_978698], al
loc_455c07:
mov cx, word ptr [esi + 022h]
movsx eax, cx
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 0Ch]
fsub dword ptr [eax]
fld dword ptr [eax + 010h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 03Ch]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 010h]
fld dword ptr [esp + 03Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_455c46
fld dword ptr [esp + 03Ch]
jmp short loc_455c4a
loc_455c46:
fld dword ptr [esp + 010h]
loc_455c4a:
fld st(1)
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
je short loc_455c72
fstp st(0)
fld dword ptr [esp + 03Ch]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_455c6e
fld dword ptr [esp + 03Ch]
jmp short loc_455c72
loc_455c6e:
fld dword ptr [esp + 010h]
loc_455c72:
fdivr dword ptr ds:[unk_858f08]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 041h
jne short loc_455c8f
fstp st(0)
fld dword ptr ds:[fOne]
loc_455c8f:
cmp cx, 016Ah
fsub dword ptr ds:[fOne]
fmul dword ptr ds:[unk_858cc8]
fadd dword ptr ds:[fOne]
fstp dword ptr [esp + 03Ch]
jne short loc_455cb4
mov dword ptr [esp + 03Ch], 03F99999Ah
loc_455cb4:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
and eax, 07FFh
test eax, eax
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
jge short loc_455cd0
fadd dword ptr ds:[unk_858c54]
loc_455cd0:
fmul dword ptr ds:[unk_859b0c]
mov eax, dword ptr [esi + 014h]
xor edi, edi
cmp eax, edi
fld st(0)
fcos
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 014h]
fsin
fmul dword ptr [esp + 03Ch]
fstp dword ptr [esp + 018h]
jne short loc_455d08
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_455d08:
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx], eax
cmp dword ptr [esi + 014h], edi
jne short loc_455d29
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_455d29:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 4], eax
cmp dword ptr [esi + 014h], edi
jne short loc_455d4b
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_455d4b:
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 8], edi
cmp dword ptr [esi + 014h], edi
jne short loc_455d69
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_455d69:
fld dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 014h]
fchs
fstp dword ptr [ecx + 010h]
mov eax, dword ptr [esi + 014h]
cmp eax, edi
jne short loc_455d8f
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_455d8f:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 014h], ecx
cmp dword ptr [esi + 014h], edi
jne short loc_455db1
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_455db1:
mov eax, dword ptr [esi + 014h]
mov dword ptr [eax + 018h], edi
cmp dword ptr [esi + 014h], edi
jne short loc_455dcf
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_455dcf:
mov edx, dword ptr [esi + 014h]
mov dword ptr [edx + 020h], edi
cmp dword ptr [esi + 014h], edi
jne short loc_455ded
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_455ded:
mov ecx, dword ptr [esi + 014h]
mov dword ptr [ecx + 024h], edi
cmp dword ptr [esi + 014h], edi
jne short loc_455e0b
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_455e0b:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax + 028h], ecx
loc_455e15:
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
db 090h,090h,090h
.text ends
end
