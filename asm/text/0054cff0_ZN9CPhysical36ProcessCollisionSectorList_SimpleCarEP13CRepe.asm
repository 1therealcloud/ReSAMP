.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint:near
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:near
extern _ZN9CPhysical13ApplyFrictionEPS_fR9CColPoint:near
extern _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_:near
extern _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK7CEntity13GetIsTouchingERK7CVectorf:near
extern _ZNK7CEntity14GetBoundCentreER7CVector:near
extern g_surfaceInfos:byte
extern unk_85ba50:byte
extern unk_b73c98:byte
extern unk_b74218:byte
public _ZN9CPhysical36ProcessCollisionSectorList_SimpleCarEP13CRepeatSector
public loc_54d007
public loc_54d02c
public loc_54d050
public loc_54d06c
public loc_54d074
public loc_54d082
public loc_54d0ba
public loc_54d0cf
public loc_54d11f
public loc_54d12b
public loc_54d13f
public loc_54d170
public loc_54d1ad
public loc_54d1b8
public loc_54d270
public loc_54d2e2
public loc_54d2f4
public loc_54d338
public loc_54d3f0
public loc_54d462
public loc_54d470
public loc_54d4b5
public loc_54d4c4
public loc_54d536
public loc_54d53c
public loc_54d55f
.text segment byte public use32 'CODE'
_ZN9CPhysical36ProcessCollisionSectorList_SimpleCarEP13CRepeatSector:
mov al, byte ptr ds:[unk_b74218]
sub esp, 048h
test al, 1
push esi
push edi
mov edi, ecx
jne short loc_54d007
or dword ptr ds:[unk_b74218], 1
loc_54d007:
test byte ptr [edi + 01Ch], 1
mov esi, 2
mov dword ptr [esp + 8], 0BF800000h
mov dword ptr [esp + 0Ch], 0BF800000h
jne short loc_54d02c
pop edi
xor al, al
pop esi
add esp, 048h
ret 4
loc_54d02c:
movsx eax, word ptr [edi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
mov eax, dword ptr [edx + 024h]
lea ecx, [esp + 044h]
push ecx
mov ecx, edi
mov dword ptr [esp + 01Ch], eax
call near ptr _ZNK7CEntity14GetBoundCentreER7CVector
push ebx
push ebp
nop
loc_54d050:
dec esi
mov eax, esi
sub eax, 0
mov dword ptr [esp + 024h], esi
je short loc_54d06c
dec eax
jne short loc_54d074
mov edx, dword ptr [esp + 05Ch]
add edx, 8
mov dword ptr [esp + 01Ch], edx
jmp short loc_54d074
loc_54d06c:
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [esp + 01Ch], eax
loc_54d074:
mov ecx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [ecx]
test ebp, ebp
je near ptr loc_54d12b
loc_54d082:
mov esi, dword ptr [ebp]
mov dl, byte ptr [esi + 036h]
mov ebp, dword ptr [ebp + 4]
and dl, 7
xor bl, bl
cmp dl, 4
jne short loc_54d0cf
mov eax, dword ptr [esi + 0140h]
test ah, 1
je short loc_54d0cf
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_54d0ba
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_54d0ba:
mov ecx, dword ptr [esi + 014h]
fld dword ptr [ecx + 028h]
fcomp dword ptr ds:[unk_85ba50]
fnstsw ax
test ah, 5
jp short loc_54d0cf
mov bl, 1
loc_54d0cf:
cmp esi, edi
je short loc_54d11f
test bl, bl
jne short loc_54d11f
mov dx, word ptr [esi + 02Ch]
cmp dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
je short loc_54d11f
test byte ptr [esi + 01Ch], 1
je short loc_54d11f
mov eax, dword ptr [esp + 020h]
push eax
lea ecx, [esp + 050h]
push ecx
mov ecx, esi
call near ptr _ZNK7CEntity13GetIsTouchingERK7CVectorf
test al, al
je short loc_54d11f
mov dx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
push offset unk_b73c98
mov word ptr [esi + 02Ch], dx
mov eax, dword ptr [edi]
push esi
mov ecx, edi
call dword ptr [eax + 058h]
test eax, eax
mov dword ptr [esp + 018h], eax
jg short loc_54d13f
loc_54d11f:
test ebp, ebp
jne near ptr loc_54d082
mov esi, dword ptr [esp + 024h]
loc_54d12b:
test esi, esi
jne near ptr loc_54d050
pop ebp
pop ebx
pop edi
xor al, al
pop esi
add esp, 048h
ret 4
loc_54d13f:
mov ecx, dword ptr [edi + 01Ch]
mov dword ptr [esp + 05Ch], ecx
shr ecx, 3
and cl, 1
je short loc_54d1b8
mov edx, dword ptr [esi + 01Ch]
shr edx, 3
test dl, 1
je short loc_54d1b8
test eax, eax
jle near ptr loc_54d53c
mov ebx, offset unk_b73c98
mov ebp, eax
jmp short loc_54d170
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_54d170:
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 014h]
push ecx
push ebx
push esi
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_
test al, al
je short loc_54d1ad
mov edx, dword ptr [esp + 010h]
push 03F800000h
push ebx
push esi
push edx
mov ecx, edi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
mov eax, dword ptr [esp + 014h]
push 0BF800000h
push ebx
push edi
push eax
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
loc_54d1ad:
add ebx, 02Ch
dec ebp
jne short loc_54d170
jmp near ptr loc_54d53c
loc_54d1b8:
test cl, cl
je near ptr loc_54d338
lea ebx, [edi + 05Ch]
mov ecx, ebx
mov edx, dword ptr [ecx]
mov dword ptr [esp + 034h], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 03Ch], ecx
lea ecx, [edi + 068h]
mov edx, ecx
mov ebp, dword ptr [edx]
mov dword ptr [esp + 040h], ebp
mov ebp, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 048h], edx
mov edx, dword ptr [esp + 05Ch]
and edx, 0FFFFFFF7h
test eax, eax
mov dword ptr [esp + 044h], ebp
mov dword ptr [edi + 01Ch], edx
mov dword ptr [esp + 028h], 0
mov ebp, dword ptr [esp + 028h]
mov edx, ebx
mov dword ptr [edx], ebp
mov dword ptr [esp + 02Ch], 0
mov ebp, dword ptr [esp + 02Ch]
mov dword ptr [edx + 4], ebp
mov dword ptr [esp + 030h], 0
mov ebp, dword ptr [esp + 030h]
mov dword ptr [edx + 8], ebp
mov dword ptr [esp + 028h], 0
mov ebp, dword ptr [esp + 028h]
mov edx, ecx
mov dword ptr [edx], ebp
mov dword ptr [esp + 02Ch], 0
mov ebp, dword ptr [esp + 02Ch]
mov dword ptr [edx + 4], ebp
mov dword ptr [esp + 030h], 0
mov ebp, dword ptr [esp + 030h]
mov dword ptr [esp + 020h], ecx
mov dword ptr [edx + 8], ebp
jle near ptr loc_54d2f4
mov ebp, offset unk_b73c98
mov dword ptr [esp + 05Ch], eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_54d270:
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 014h]
push ecx
push ebp
push esi
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_
test al, al
je short loc_54d2e2
mov edx, dword ptr [esp + 010h]
push 03F800000h
push ebp
push esi
push edx
mov ecx, edi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
mov eax, dword ptr [esp + 014h]
push 0BF800000h
push ebp
push edi
push eax
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
push ebp
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint
fidiv dword ptr [esp + 018h]
push ebp
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
push ecx
push esi
mov ecx, edi
call near ptr _ZN9CPhysical13ApplyFrictionEPS_fR9CColPoint
test al, al
je short loc_54d2e2
mov edx, dword ptr [edi + 01Ch]
mov eax, 8
or edx, eax
mov dword ptr [edi + 01Ch], edx
or dword ptr [esi + 01Ch], eax
loc_54d2e2:
mov eax, dword ptr [esp + 05Ch]
add ebp, 02Ch
dec eax
mov dword ptr [esp + 05Ch], eax
jne short loc_54d270
mov ecx, dword ptr [esp + 020h]
loc_54d2f4:
mov ebp, dword ptr [edi + 01Ch]
mov edx, ebp
shr edx, 3
test dl, 1
jne near ptr loc_54d53c
mov eax, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
mov dword ptr [ebx], eax
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [ebx + 4], edx
mov edx, dword ptr [esp + 040h]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 048h]
mov dword ptr [ebx + 8], eax
mov eax, dword ptr [esp + 044h]
or ebp, 8
mov dword ptr [ecx + 4], eax
mov dword ptr [edi + 01Ch], ebp
mov dword ptr [ecx + 8], edx
jmp near ptr loc_54d53c
loc_54d338:
mov ecx, dword ptr [esi + 01Ch]
mov edx, ecx
shr edx, 3
test dl, 1
je near ptr loc_54d4b5
lea ebx, [esi + 05Ch]
mov edx, ebx
mov ebp, dword ptr [edx]
mov dword ptr [esp + 034h], ebp
mov ebp, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 03Ch], edx
lea edx, [esi + 068h]
mov dword ptr [esp + 038h], ebp
mov ebp, dword ptr [edx]
and ecx, 0FFFFFFF7h
test eax, eax
mov dword ptr [esp + 028h], ebp
mov ebp, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 030h], edx
mov dword ptr [esi + 01Ch], ecx
mov dword ptr [esp + 040h], 0
mov edx, dword ptr [esp + 040h]
mov ecx, ebx
mov dword ptr [ecx], edx
mov dword ptr [esp + 044h], 0
mov edx, dword ptr [esp + 044h]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 048h], 0
mov edx, dword ptr [esp + 048h]
mov dword ptr [ecx + 8], edx
mov dword ptr [esp + 040h], 0
mov edx, dword ptr [esp + 040h]
lea ecx, [esi + 068h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 044h], 0
mov edx, dword ptr [esp + 044h]
mov dword ptr [ecx + 4], edx
mov dword ptr [esp + 048h], 0
mov edx, dword ptr [esp + 048h]
mov dword ptr [esp + 02Ch], ebp
mov dword ptr [ecx + 8], edx
jle near ptr loc_54d470
mov ebp, offset unk_b73c98
mov dword ptr [esp + 05Ch], eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_54d3f0:
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 014h]
push ecx
push ebp
push esi
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_
test al, al
je short loc_54d462
mov edx, dword ptr [esp + 010h]
push 03F800000h
push ebp
push esi
push edx
mov ecx, edi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
mov eax, dword ptr [esp + 014h]
push 0BF800000h
push ebp
push edi
push eax
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
push ebp
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint
fidiv dword ptr [esp + 018h]
push ebp
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
push ecx
push esi
mov ecx, edi
call near ptr _ZN9CPhysical13ApplyFrictionEPS_fR9CColPoint
test al, al
je short loc_54d462
mov edx, dword ptr [edi + 01Ch]
mov eax, 8
or edx, eax
mov dword ptr [edi + 01Ch], edx
or dword ptr [esi + 01Ch], eax
loc_54d462:
mov eax, dword ptr [esp + 05Ch]
add ebp, 02Ch
dec eax
mov dword ptr [esp + 05Ch], eax
jne short loc_54d3f0
loc_54d470:
mov eax, dword ptr [esi + 01Ch]
mov edx, eax
shr edx, 3
test dl, 1
jne near ptr loc_54d53c
mov ecx, dword ptr [esp + 038h]
mov edx, dword ptr [esp + 03Ch]
or eax, 8
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [esp + 034h]
mov dword ptr [ebx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [ebx + 4], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [ebx + 8], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [esi + 068h], eax
mov dword ptr [esi + 06Ch], ecx
mov dword ptr [esi + 070h], edx
jmp near ptr loc_54d53c
loc_54d4b5:
test eax, eax
jle near ptr loc_54d53c
mov ebp, offset unk_b73c98
mov ebx, eax
loc_54d4c4:
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 014h]
push ecx
push ebp
push esi
mov ecx, edi
call near ptr _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_
test al, al
je short loc_54d536
mov edx, dword ptr [esp + 010h]
push 03F800000h
push ebp
push esi
push edx
mov ecx, edi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
mov eax, dword ptr [esp + 014h]
push 0BF800000h
push ebp
push edi
push eax
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
push ebp
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint
fidiv dword ptr [esp + 018h]
push ebp
fstp dword ptr [esp + 060h]
mov ecx, dword ptr [esp + 060h]
push ecx
push esi
mov ecx, edi
call near ptr _ZN9CPhysical13ApplyFrictionEPS_fR9CColPoint
test al, al
je short loc_54d536
mov edx, dword ptr [edi + 01Ch]
mov eax, 8
or edx, eax
mov dword ptr [edi + 01Ch], edx
or dword ptr [esi + 01Ch], eax
loc_54d536:
add ebp, 02Ch
dec ebx
jne short loc_54d4c4
loc_54d53c:
mov al, byte ptr [esi + 036h]
mov dl, al
and dl, 0F8h
cmp dl, 010h
jne short loc_54d55f
and al, 7
or al, 018h
mov byte ptr [esi + 036h], al
and al, 7
cmp al, 2
jne short loc_54d55f
push esi
call near ptr _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
add esp, 4
loc_54d55f:
pop ebp
pop ebx
pop edi
mov al, 1
pop esi
add esp, 048h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
