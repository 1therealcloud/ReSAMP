.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern PHYSICAL_CARCAR_FRICTION_MULT:byte
extern PHYSICAL_CAR_FRICTION_MULT:byte
extern PHYSICAL_CAR_FRICTION_SPEED_LIMSQR:byte
extern PHYSICAL_CAR_FRICTION_TURN_LIMSQR:byte
extern _Z13FindPlayerPedi:near
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14SurfaceInfos_c16GetAdhesionGroupEj:near
extern _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint:near
extern _ZN4CPed14KillPedWithCarEP8CVehiclefb:near
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld12bSecondShiftE:byte
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZN6CWorld22bNoMoreCollisionTorqueE:byte
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType:near
extern _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle:near
extern _ZN9CPhysical13ApplyFrictionEPS_fR9CColPoint:near
extern _ZN9CPhysical13ApplyFrictionEfR9CColPoint:near
extern _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_:near
extern _ZN9CPhysical18ApplySoftCollisionEP7CEntityR9CColPointRf:near
extern _ZN9CPhysical18ApplySoftCollisionEPS_R9CColPointRfS3_:near
extern _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf:near
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK7CEntity13GetIsTouchingERK7CVectorf:near
extern _ZNK7CEntity14GetBoundCentreER7CVector:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_54ba60:near
extern _scaleVector:near
extern _vectorOpPlus:near
extern dotProduct:near
extern dummy_4633E0:near
extern fOne:byte
extern fZero:byte
extern g_blendDist_:byte
extern g_surfaceInfos:byte
extern sub_532d40:near
extern sub_544d50:near
extern unk_858b3c:byte
extern unk_858c24:byte
extern unk_858cc4:byte
extern unk_858cc8:byte
extern unk_858cd8:byte
extern unk_858ee4:byte
extern unk_859978:byte
extern unk_863c1c:byte
extern unk_b73710:byte
extern unk_b73720:byte
extern unk_b73734:byte
extern unk_b73c90:byte
public _ZN9CPhysical26ProcessCollisionSectorListEii
public loc_54ba91
public loc_54bb00
public loc_54bb1b
public loc_54bb50
public loc_54bb64
public loc_54bb6d
public loc_54bb73
public loc_54bb7c
public loc_54bb7f
public def_54BB5D
public loc_54bb91
public loc_54bc27
public loc_54bc40
public loc_54bc4a
public loc_54bc6e
public loc_54bc7d
public loc_54bc8d
public loc_54bcb5
public loc_54bcd2
public loc_54bd83
public loc_54bd96
public loc_54bda1
public loc_54bdd6
public loc_54bded
public loc_54be02
public loc_54be2c
public loc_54be3f
public loc_54be56
public loc_54bf40
public loc_54bf5b
public loc_54bf6a
public loc_54bf9c
public loc_54bfb3
public loc_54c02a
public loc_54c03c
public loc_54c05e
public loc_54c081
public loc_54c0bb
public loc_54c0cd
public loc_54c124
public loc_54c202
public loc_54c21d
public loc_54c22c
public loc_54c25e
public loc_54c275
public loc_54c2ec
public loc_54c2fe
public loc_54c320
public loc_54c343
public loc_54c37d
public loc_54c38f
public loc_54c3e6
public loc_54c400
public loc_54c427
public loc_54c459
public loc_54c470
public loc_54c4e7
public loc_54c4f9
public loc_54c51b
public loc_54c53e
public loc_54c570
public loc_54c586
public loc_54c5c2
public loc_54c5d6
public loc_54c633
public loc_54c64c
public loc_54c6a5
public loc_54c724
public loc_54c77d
public loc_54c796
public loc_54c7a2
public loc_54c7f6
public loc_54c877
public loc_54c8d0
public loc_54c8e9
public loc_54c8f0
public loc_54c900
public loc_54c923
public loc_54c936
public loc_54c944
public loc_54c94b
public loc_54c9d0
public loc_54c9e7
public loc_54ca24
public loc_54ca3c
public loc_54ca51
public loc_54ca66
public loc_54ca74
public loc_54ca83
public loc_54ca94
public loc_54caaf
public loc_54caf0
public loc_54cb31
public loc_54cb44
public loc_54cb5b
public loc_54cba3
public loc_54cbb2
public loc_54cbd9
public loc_54cc16
public loc_54cc20
public loc_54cc45
public loc_54cc59
public loc_54cc5d
public loc_54cc7b
public loc_54cc83
public loc_54ccb0
public loc_54ccce
public loc_54cce3
public loc_54ccf2
public loc_54cd04
public loc_54cdda
public loc_54ce00
public loc_54cea6
public loc_54cee5
public loc_54cefc
public loc_54cf32
public loc_54cf54
public loc_54cf6a
public loc_54cf8d
public loc_54cfac
public loc_54cfc3
public jpt_54BB5D
.text segment byte public use32 'CODE'
_ZN9CPhysical26ProcessCollisionSectorListEii:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_54ba60
push eax
mov al, byte ptr ds:[unk_b73c90]
mov dword ptr fs:[0], esp
sub esp, 01D4h
test al, 1
push ebx
push ebp
push esi
push edi
mov esi, ecx
jne short loc_54ba91
or dword ptr ds:[unk_b73c90], 1
loc_54ba91:
movsx eax, word ptr [esi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
xor ebx, ebx
mov byte ptr [esp + 012h], bl
mov byte ptr [esp + 029h], bl
mov byte ptr [esp + 02Ah], bl
mov byte ptr [esp + 013h], bl
mov eax, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + 024h]
lea edx, [esp + 010Ch]
mov dword ptr [esp + 0C4h], ecx
push edx
mov ecx, esi
mov ebp, 4
mov dword ptr [esp + 018h], 0BF800000h
mov dword ptr [esp + 020h], 0BF800000h
mov byte ptr [esp + 02Fh], bl
call near ptr _ZNK7CEntity14GetBoundCentreER7CVector
mov edx, dword ptr [esp + 01F4h]
xor eax, eax
cmp edx, ebx
setle al
dec eax
and eax, edx
mov edi, eax
cmp edi, 077h
jl short loc_54bb00
mov edi, 077h
loc_54bb00:
mov eax, dword ptr [esp + 01F8h]
xor ecx, ecx
cmp eax, ebx
setle cl
dec ecx
and ecx, eax
cmp ecx, 077h
jl short loc_54bb1b
mov ecx, 077h
loc_54bb1b:
imul ecx, ecx, 078h
add ecx, edi
and eax, 0Fh
lea ecx, [ecx*8 + _ZN6CWorld11ms_aSectorsE]
and edx, 0Fh
shl eax, 4
mov dword ptr [esp + 08Ch], ecx
add eax, edx
lea ecx, [eax + eax*2]
lea ecx, [ecx*4 + _ZN6CWorld17ms_aRepeatSectorsE]
mov dword ptr [esp + 0E0h], ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_54bb50:
dec ebp
cmp ebp, 3
mov dword ptr [esp + 0A8h], ebp
db 077h,026h ; ja 0x54bb83
db 0FFh,024h,0ADh ; jmp dword ptr [ebp*4 + 0x54cfe0]
dd offset jpt_54BB5D
loc_54bb64:
mov edx, dword ptr [esp + 08Ch]
jmp short loc_54bb7f
loc_54bb6d:
mov dword ptr [esp + 03Ch], ecx
jmp short def_54BB5D
loc_54bb73:
lea eax, [ecx + 8]
mov dword ptr [esp + 03Ch], eax
jmp short def_54BB5D
loc_54bb7c:
lea edx, [ecx + 4]
loc_54bb7f:
mov dword ptr [esp + 03Ch], edx
def_54BB5D:
mov eax, dword ptr [esp + 03Ch]
mov eax, dword ptr [eax]
cmp eax, ebx
je near ptr loc_54cfac
loc_54bb91:
mov edi, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
test byte ptr [edi + 01Ch], 1
mov dword ptr [esp + 0E4h], ecx
je near ptr loc_54cf8d
cmp edi, esi
je near ptr loc_54cf8d
mov ax, word ptr [edi + 02Ch]
cmp ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
je near ptr loc_54cf8d
mov edx, dword ptr [esp + 0C4h]
push edx
lea eax, [esp + 0110h]
push eax
mov ecx, edi
call near ptr _ZNK7CEntity13GetIsTouchingERK7CVectorf
test al, al
je near ptr loc_54cf54
mov eax, dword ptr [esi + 040h]
and eax, 0FFFFEFFFh
mov byte ptr [esp + 012h], 0
mov byte ptr [esp + 029h], 0
mov byte ptr [esp + 02Ah], 0
mov byte ptr [esp + 013h], 0
mov dword ptr [esi + 040h], eax
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 1
mov edx, eax
jne near ptr loc_54bcb5
test dl, 040h
mov byte ptr [esp + 029h], 0
je short loc_54bc27
mov eax, dword ptr [esi + 01Ch]
shr eax, 4
db 084h,0C1h ; test cl, al
je short loc_54bc27
mov byte ptr [esp + 013h], cl
loc_54bc27:
test dl, 4
je short loc_54bc4a
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne short loc_54bc40
cmp dword ptr [esi + 0594h], 6
jne short loc_54bc4a
loc_54bc40:
mov byte ptr [esp + 012h], 1
jmp near ptr loc_54bcd2
loc_54bc4a:
mov ecx, dword ptr [esi + 0FCh]
cmp ecx, ebx
je short loc_54bc6e
mov al, byte ptr [ecx + 036h]
and al, 7
cmp al, 1
jbe short loc_54bc6e
cmp al, 5
jae short loc_54bc6e
test byte ptr [ecx + 040h], 4
je short loc_54bc6e
mov byte ptr [esp + 012h], 1
jmp short loc_54bcd2
loc_54bc6e:
cmp dword ptr [esi + 0128h], edi
jne short loc_54bc7d
mov byte ptr [esp + 012h], 1
jmp short loc_54bcd2
loc_54bc7d:
test dl, dl
jns short loc_54bc8d
test dl, 2
jne short loc_54bc8d
mov byte ptr [esp + 012h], 1
jmp short loc_54bcd2
loc_54bc8d:
test edx, 01000000h
je short loc_54bcd2
mov al, byte ptr [esi + 036h]
shr al, 3
test al, al
je short loc_54bcd2
cmp al, 8
je short loc_54bcd2
mov ecx, edi
call near ptr sub_532d40
test al, al
je short loc_54bcd2
mov byte ptr [esp + 012h], 1
jmp short loc_54bcd2
loc_54bcb5:
mov edx, dword ptr [esi]
lea eax, [esp + 013h]
push eax
lea ecx, [esp + 02Eh]
push ecx
lea eax, [esp + 031h]
push eax
lea ecx, [esp + 01Eh]
push ecx
push ebx
push edi
mov ecx, esi
call dword ptr [edx + 03Ch]
loc_54bcd2:
test byte ptr [esi + 01Ch], 1
je near ptr loc_54cefc
mov al, byte ptr [esp + 029h]
test al, al
jne near ptr loc_54cefc
mov al, byte ptr [esp + 012h]
test al, al
jne near ptr loc_54cefc
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 1
je near ptr loc_54c94b
test byte ptr [edi + 040h], 8
jne near ptr loc_54c94b
mov al, byte ptr [esp + 02Ah]
test al, al
jne near ptr loc_54c94b
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
push offset unk_b73710
mov word ptr [edi + 02Ch], ax
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 058h]
mov edx, eax
cmp edx, ebx
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 018h], ebx
jle near ptr loc_54cf8d
mov eax, dword ptr [esi + 01Ch]
mov ecx, eax
shr ecx, 3
and cl, 1
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 02Ch], 0
je near ptr loc_54be56
mov ebx, dword ptr [edi + 01Ch]
shr ebx, 3
test bl, 1
je near ptr loc_54be56
test edx, edx
jle near ptr loc_54c586
mov ebp, offset unk_b73734
mov dword ptr [esp + 024h], edx
loc_54bd83:
mov al, byte ptr [esp + 013h]
test al, al
jne short loc_54be02
mov al, byte ptr [ebp - 3]
cmp al, 0Dh
jb short loc_54bd96
cmp al, 010h
jbe short loc_54be02
loc_54bd96:
mov al, byte ptr [ebp]
cmp al, 0Dh
jb short loc_54bda1
cmp al, 010h
jbe short loc_54be02
loc_54bda1:
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 018h]
push ecx
lea ebx, [ebp - 024h]
push ebx
push edi
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_
test al, al
je near ptr loc_54be3f
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jne short loc_54bdd6
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 034h], edx
loc_54bdd6:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_54bded
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 02Ch], eax
loc_54bded:
mov ecx, dword ptr [esp + 014h]
push 03F800000h
push ebx
push edi
push ecx
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
jmp short loc_54be2c
loc_54be02:
mov edx, dword ptr [esp + 018h]
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 018h]
push ecx
lea ebx, [ebp - 024h]
push ebx
inc edx
push edi
mov ecx, esi
mov dword ptr [esp + 028h], edx
call near ptr _ZN9CPhysical18ApplySoftCollisionEPS_R9CColPointRfS3_
mov al, byte ptr [ebp]
cmp al, 0Dh
jb short loc_54be3f
cmp al, 010h
ja short loc_54be3f
loc_54be2c:
mov edx, dword ptr [esp + 01Ch]
push 0BF800000h
push ebx
push esi
mov ecx, edi
push edx
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
loc_54be3f:
mov eax, dword ptr [esp + 024h]
add ebp, 02Ch
dec eax
mov dword ptr [esp + 024h], eax
jne near ptr loc_54bd83
jmp near ptr loc_54c586
loc_54be56:
test cl, cl
je near ptr loc_54c124
lea ebx, [esi + 05Ch]
mov ecx, ebx
mov ebp, dword ptr [ecx]
mov dword ptr [esp + 090h], ebp
mov ebp, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 098h], ecx
lea ecx, [esi + 068h]
mov dword ptr [esp + 094h], ebp
mov ebp, dword ptr [ecx]
and eax, 0FFFFFFF7h
test edx, edx
mov dword ptr [esp + 09Ch], ebp
mov ebp, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 0A4h], ecx
mov dword ptr [esi + 01Ch], eax
mov dword ptr [esp + 0C8h], 0
mov ecx, dword ptr [esp + 0C8h]
mov eax, ebx
mov dword ptr [eax], ecx
mov dword ptr [esp + 0CCh], 0
mov ecx, dword ptr [esp + 0CCh]
mov dword ptr [eax + 4], ecx
mov dword ptr [esp + 0D0h], 0
mov ecx, dword ptr [esp + 0D0h]
mov dword ptr [eax + 8], ecx
mov dword ptr [esp + 0B8h], 0
mov ecx, dword ptr [esp + 0B8h]
lea eax, [esi + 068h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 0BCh], 0
mov ecx, dword ptr [esp + 0BCh]
mov dword ptr [eax + 4], ecx
mov dword ptr [esp + 0C0h], 0
mov ecx, dword ptr [esp + 0C0h]
mov dword ptr [esp + 0A0h], ebp
mov dword ptr [eax + 8], ecx
jle near ptr loc_54c0cd
mov ebp, offset unk_b73710
mov dword ptr [esp + 030h], edx
jmp short loc_54bf40
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_54bf40:
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_54c081
mov al, byte ptr [ebp + 021h]
cmp al, 0Dh
jb short loc_54bf5b
cmp al, 010h
jbe near ptr loc_54c081
loc_54bf5b:
mov al, byte ptr [ebp + 024h]
cmp al, 0Dh
jb short loc_54bf6a
cmp al, 010h
jbe near ptr loc_54c081
loc_54bf6a:
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 018h]
push eax
push ebp
push edi
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_
test al, al
je near ptr loc_54c0bb
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jne short loc_54bf9c
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 034h], ecx
loc_54bf9c:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_54bfb3
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 02Ch], edx
loc_54bfb3:
mov eax, dword ptr [esp + 014h]
push 03F800000h
push ebp
push edi
push eax
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
mov ecx, dword ptr [esp + 01Ch]
push 0BF800000h
push ebp
push esi
push ecx
mov ecx, edi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
push ebp
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint
fidiv dword ptr [esp + 038h]
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
fstp dword ptr [esp + 024h]
jne short loc_54c03c
mov al, byte ptr [edi + 036h]
and al, 7
db 03Ah,0C2h ; cmp al, dl
jne short loc_54c03c
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[PHYSICAL_CAR_FRICTION_SPEED_LIMSQR]
fnstsw ax
test ah, 041h
je short loc_54c02a
lea ecx, [esi + 050h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[PHYSICAL_CAR_FRICTION_TURN_LIMSQR]
fnstsw ax
test ah, 041h
jne short loc_54c03c
loc_54c02a:
fld dword ptr [esp + 024h]
fmul dword ptr ds:[PHYSICAL_CARCAR_FRICTION_MULT]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 024h]
loc_54c03c:
mov ecx, edi
call near ptr dummy_4633E0
test al, al
push ebp
je short loc_54c05e
mov ecx, dword ptr [esp + 028h]
push ecx
mov ecx, esi
call near ptr _ZN9CPhysical13ApplyFrictionEfR9CColPoint
test al, al
je short loc_54c0bb
or dword ptr [esi + 01Ch], 8
jmp short loc_54c0bb
loc_54c05e:
mov edx, dword ptr [esp + 028h]
push edx
push edi
mov ecx, esi
call near ptr _ZN9CPhysical13ApplyFrictionEPS_fR9CColPoint
test al, al
je short loc_54c0bb
mov edx, dword ptr [esi + 01Ch]
mov eax, 8
or edx, eax
mov dword ptr [esi + 01Ch], edx
or dword ptr [edi + 01Ch], eax
jmp short loc_54c0bb
loc_54c081:
mov edx, dword ptr [esp + 018h]
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 018h]
push ecx
push ebp
inc edx
push edi
mov ecx, esi
mov dword ptr [esp + 028h], edx
call near ptr _ZN9CPhysical18ApplySoftCollisionEPS_R9CColPointRfS3_
mov al, byte ptr [ebp + 024h]
cmp al, 0Dh
jb short loc_54c0bb
cmp al, 010h
ja short loc_54c0bb
mov edx, dword ptr [esp + 01Ch]
push 0BF800000h
push ebp
push esi
push edx
mov ecx, edi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
loc_54c0bb:
mov eax, dword ptr [esp + 030h]
add ebp, 02Ch
dec eax
mov dword ptr [esp + 030h], eax
jne near ptr loc_54bf40
loc_54c0cd:
mov eax, dword ptr [esi + 01Ch]
mov ecx, eax
shr ecx, 3
test cl, 1
jne near ptr loc_54c586
mov edx, dword ptr [esp + 090h]
mov ecx, dword ptr [esp + 098h]
or eax, 8
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [esp + 094h]
mov dword ptr [ebx], edx
mov edx, dword ptr [esp + 09Ch]
mov dword ptr [ebx + 4], eax
mov eax, dword ptr [esp + 0A0h]
mov dword ptr [ebx + 8], ecx
mov ecx, dword ptr [esp + 0A4h]
mov dword ptr [esi + 068h], edx
mov dword ptr [esi + 06Ch], eax
mov dword ptr [esi + 070h], ecx
jmp near ptr loc_54c586
loc_54c124:
mov eax, dword ptr [edi + 01Ch]
mov ecx, eax
shr ecx, 3
test cl, 1
je near ptr loc_54c3e6
lea ebx, [edi + 05Ch]
mov edx, ebx
mov ecx, dword ptr [edx]
mov dword ptr [esp + 0D4h], ecx
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 0DCh], edx
mov dword ptr [esp + 0D8h], ecx
lea ecx, [edi + 068h]
mov edx, ecx
mov ebp, dword ptr [edx]
and eax, 0FFFFFFF7h
mov dword ptr [esp + 080h], ebp
mov ebp, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [edi + 01Ch], eax
mov dword ptr [esp + 088h], edx
mov dword ptr [esp + 0ACh], 0
mov edx, dword ptr [esp + 0ACh]
mov eax, ebx
mov dword ptr [eax], edx
mov dword ptr [esp + 0B0h], 0
mov edx, dword ptr [esp + 0B0h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 0B4h], 0
mov edx, dword ptr [esp + 0B4h]
mov dword ptr [eax + 8], edx
mov dword ptr [esp + 074h], 0
mov eax, dword ptr [esp + 074h]
mov dword ptr [ecx], eax
mov dword ptr [esp + 078h], 0
mov edx, dword ptr [esp + 078h]
mov dword ptr [esp + 07Ch], 0
mov eax, dword ptr [esp + 07Ch]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov eax, dword ptr [esp + 038h]
test eax, eax
mov dword ptr [esp + 084h], ebp
jle near ptr loc_54c38f
mov ecx, eax
mov ebp, offset unk_b73710
mov dword ptr [esp + 030h], ecx
loc_54c202:
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_54c343
mov al, byte ptr [ebp + 021h]
cmp al, 0Dh
jb short loc_54c21d
cmp al, 010h
jbe near ptr loc_54c343
loc_54c21d:
mov al, byte ptr [ebp + 024h]
cmp al, 0Dh
jb short loc_54c22c
cmp al, 010h
jbe near ptr loc_54c343
loc_54c22c:
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 018h]
push eax
push ebp
push edi
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_
test al, al
je near ptr loc_54c37d
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jne short loc_54c25e
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 034h], ecx
loc_54c25e:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_54c275
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 02Ch], edx
loc_54c275:
mov eax, dword ptr [esp + 014h]
push 03F800000h
push ebp
push edi
push eax
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
mov ecx, dword ptr [esp + 01Ch]
push 0BF800000h
push ebp
push esi
push ecx
mov ecx, edi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
push ebp
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint
fidiv dword ptr [esp + 038h]
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
fstp dword ptr [esp + 024h]
jne short loc_54c2fe
mov al, byte ptr [edi + 036h]
and al, 7
db 03Ah,0C2h ; cmp al, dl
jne short loc_54c2fe
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[PHYSICAL_CAR_FRICTION_SPEED_LIMSQR]
fnstsw ax
test ah, 041h
je short loc_54c2ec
lea ecx, [esi + 050h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[PHYSICAL_CAR_FRICTION_TURN_LIMSQR]
fnstsw ax
test ah, 041h
jne short loc_54c2fe
loc_54c2ec:
fld dword ptr [esp + 024h]
fmul dword ptr ds:[PHYSICAL_CARCAR_FRICTION_MULT]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 024h]
loc_54c2fe:
mov ecx, edi
call near ptr dummy_4633E0
test al, al
push ebp
je short loc_54c320
mov ecx, dword ptr [esp + 028h]
push ecx
mov ecx, esi
call near ptr _ZN9CPhysical13ApplyFrictionEfR9CColPoint
test al, al
je short loc_54c37d
or dword ptr [esi + 01Ch], 8
jmp short loc_54c37d
loc_54c320:
mov edx, dword ptr [esp + 028h]
push edx
push edi
mov ecx, esi
call near ptr _ZN9CPhysical13ApplyFrictionEPS_fR9CColPoint
test al, al
je short loc_54c37d
mov edx, dword ptr [esi + 01Ch]
mov eax, 8
or edx, eax
mov dword ptr [esi + 01Ch], edx
or dword ptr [edi + 01Ch], eax
jmp short loc_54c37d
loc_54c343:
mov edx, dword ptr [esp + 018h]
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 018h]
push ecx
push ebp
inc edx
push edi
mov ecx, esi
mov dword ptr [esp + 028h], edx
call near ptr _ZN9CPhysical18ApplySoftCollisionEPS_R9CColPointRfS3_
mov al, byte ptr [ebp + 024h]
cmp al, 0Dh
jb short loc_54c37d
cmp al, 010h
ja short loc_54c37d
mov edx, dword ptr [esp + 01Ch]
push 0BF800000h
push ebp
push esi
push edx
mov ecx, edi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
loc_54c37d:
mov eax, dword ptr [esp + 030h]
add ebp, 02Ch
dec eax
mov dword ptr [esp + 030h], eax
jne near ptr loc_54c202
loc_54c38f:
mov eax, dword ptr [edi + 01Ch]
mov ecx, eax
shr ecx, 3
test cl, 1
jne near ptr loc_54c586
mov edx, dword ptr [esp + 0D4h]
mov ecx, dword ptr [esp + 0DCh]
or eax, 8
mov dword ptr [edi + 01Ch], eax
mov eax, dword ptr [esp + 0D8h]
mov dword ptr [ebx], edx
mov edx, dword ptr [esp + 080h]
mov dword ptr [ebx + 4], eax
mov eax, dword ptr [esp + 084h]
mov dword ptr [ebx + 8], ecx
mov ecx, dword ptr [esp + 088h]
mov dword ptr [edi + 068h], edx
mov dword ptr [edi + 06Ch], eax
mov dword ptr [edi + 070h], ecx
jmp near ptr loc_54c586
loc_54c3e6:
test edx, edx
jle near ptr loc_54c586
mov ebx, dword ptr [esp + 018h]
mov ebp, offset unk_b73710
mov dword ptr [esp + 030h], edx
jmp short loc_54c400
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_54c400:
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_54c53e
mov al, byte ptr [ebp + 021h]
cmp al, 0Dh
jb short loc_54c427
cmp al, 010h
jbe near ptr loc_54c53e
cmp al, 0Dh
jb short loc_54c427
cmp al, 010h
jbe near ptr loc_54c53e
loc_54c427:
lea edx, [esp + 01Ch]
push edx
lea eax, [esp + 018h]
push eax
push ebp
push edi
mov ecx, esi
call near ptr _ZN9CPhysical14ApplyCollisionEPS_R9CColPointRfS3_
test al, al
je near ptr loc_54c570
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 041h
jne short loc_54c459
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 034h], ecx
loc_54c459:
fld dword ptr [esp + 01Ch]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne short loc_54c470
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [esp + 02Ch], edx
loc_54c470:
mov eax, dword ptr [esp + 014h]
push 03F800000h
push ebp
push edi
push eax
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
mov ecx, dword ptr [esp + 01Ch]
push 0BF800000h
push ebp
push esi
push ecx
mov ecx, edi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
push ebp
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint
fidiv dword ptr [esp + 038h]
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
fstp dword ptr [esp + 024h]
jne short loc_54c4f9
mov al, byte ptr [edi + 036h]
and al, 7
db 03Ah,0C2h ; cmp al, dl
jne short loc_54c4f9
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[PHYSICAL_CAR_FRICTION_SPEED_LIMSQR]
fnstsw ax
test ah, 041h
je short loc_54c4e7
lea ecx, [esi + 050h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[PHYSICAL_CAR_FRICTION_TURN_LIMSQR]
fnstsw ax
test ah, 041h
jne short loc_54c4f9
loc_54c4e7:
fld dword ptr [esp + 024h]
fmul dword ptr ds:[PHYSICAL_CARCAR_FRICTION_MULT]
fmul dword ptr [esp + 014h]
fstp dword ptr [esp + 024h]
loc_54c4f9:
mov ecx, edi
call near ptr dummy_4633E0
test al, al
push ebp
je short loc_54c51b
mov ecx, dword ptr [esp + 028h]
push ecx
mov ecx, esi
call near ptr _ZN9CPhysical13ApplyFrictionEfR9CColPoint
test al, al
je short loc_54c570
or dword ptr [esi + 01Ch], 8
jmp short loc_54c570
loc_54c51b:
mov edx, dword ptr [esp + 028h]
push edx
push edi
mov ecx, esi
call near ptr _ZN9CPhysical13ApplyFrictionEPS_fR9CColPoint
test al, al
je short loc_54c570
mov edx, dword ptr [esi + 01Ch]
mov eax, 8
or edx, eax
mov dword ptr [esi + 01Ch], edx
or dword ptr [edi + 01Ch], eax
jmp short loc_54c570
loc_54c53e:
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 018h]
push ecx
push ebp
push edi
mov ecx, esi
inc ebx
call near ptr _ZN9CPhysical18ApplySoftCollisionEPS_R9CColPointRfS3_
mov al, byte ptr [ebp + 024h]
cmp al, 0Dh
jb short loc_54c570
cmp al, 010h
ja short loc_54c570
mov edx, dword ptr [esp + 01Ch]
push 0BF800000h
push ebp
push esi
push edx
mov ecx, edi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
loc_54c570:
mov eax, dword ptr [esp + 030h]
add ebp, 02Ch
dec eax
mov dword ptr [esp + 030h], eax
jne near ptr loc_54c400
mov dword ptr [esp + 018h], ebx
loc_54c586:
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
jne short loc_54c5d6
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne short loc_54c5d6
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_54c5c2
mov eax, dword ptr [edi + 01Ch]
test ah, 010h
je short loc_54c5d6
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_858cd8]
fnstsw ax
test ah, 041h
jne short loc_54c5d6
loc_54c5c2:
mov edx, dword ptr [esp + 02Ch]
push 0
push edx
push esi
mov ecx, edi
call near ptr _ZN4CPed14KillPedWithCarEP8CVehiclefb
jmp near ptr loc_54c900
loc_54c5d6:
mov bl, byte ptr [esi + 036h]
and bl, 7
cmp bl, 3
jne short loc_54c64c
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_54c64c
cmp dword ptr [edi + 0594h], 6
jne short loc_54c64c
lea ecx, [esi + 0E0h]
push ecx
lea ebp, [edi + 044h]
push ebp
call near ptr dotProduct
fcomp dword ptr ds:[unk_858cc4]
add esp, 8
fnstsw ax
test ah, 041h
je short loc_54c633
test dword ptr [esi + 0474h], 0100000h
je short loc_54c64c
mov ecx, ebp
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_859978]
fnstsw ax
test ah, 041h
jne short loc_54c64c
loc_54c633:
fld dword ptr [esp + 034h]
push 0
push ecx
db 0DCh,0C0h ; fadd st(0), st(0)
mov ecx, esi
fstp dword ptr [esp]
push edi
call near ptr _ZN4CPed14KillPedWithCarEP8CVehiclefb
jmp near ptr loc_54c900
loc_54c64c:
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 4
jne near ptr loc_54c7a2
test byte ptr [edi + 01Ch], 1
je near ptr loc_54c7a2
cmp bl, 2
jne near ptr loc_54c7a2
mov cl, byte ptr [edi + 0144h]
test cl, cl
je short loc_54c6a5
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne short loc_54c6a5
mov edx, dword ptr [esp + 02Ch]
push 032h
push esi
push offset unk_b73720
push offset unk_b73710
push edx
mov ecx, edi
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
jmp near ptr loc_54c900
loc_54c6a5:
cmp cl, 014h
jb near ptr loc_54c900
xor ebx, ebx
mov dword ptr [esp + 0188h], ebx
mov dword ptr [esp + 018Ch], ebx
movsx eax, word ptr [edi + 022h]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov eax, ecx
push ecx
add eax, 0Ch
push eax
lea ecx, [esp + 070h]
push ecx
mov dword ptr [esp + 01F8h], ebx
call near ptr CVector__Sub
mov eax, dword ptr [edi + 014h]
lea edx, [esp + 074h]
push edx
push eax
lea eax, [esp + 01A4h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 080h], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esp + 084h], edx
mov eax, dword ptr [eax + 8]
add esp, 018h
cmp ecx, ebx
mov dword ptr [esp + 070h], eax
lea eax, [ecx + 030h]
jne short loc_54c724
lea eax, [esi + 4]
loc_54c724:
fld dword ptr [eax + 8]
fcomp dword ptr [esp + 070h]
fnstsw ax
test ah, 041h
je short loc_54c77d
lea edx, [esp + 0148h]
push edx
push ecx
call near ptr _Z6InvertRK7CMatrixRS_
add esp, 8
push eax
lea ecx, [esp + 014Ch]
call near ptr _ZN7CMatrixaSERKS_
lea eax, [esp + 068h]
push eax
lea ecx, [esp + 014Ch]
push ecx
lea edx, [esp + 0120h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
add esp, 0Ch
fnstsw ax
test ah, 5
jp short loc_54c796
loc_54c77d:
push 032h
push esi
push offset unk_b73720
push offset unk_b73710
mov ecx, edi
push 042480000h
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
loc_54c796:
lea ecx, [esp + 0148h]
jmp near ptr loc_54c8f0
loc_54c7a2:
cmp bl, 4
jne near ptr loc_54c900
test byte ptr [esi + 01Ch], 1
je near ptr loc_54c900
cmp al, 2
jne near ptr loc_54c900
mov al, byte ptr [esi + 0144h]
test al, al
je short loc_54c7f6
fld dword ptr [esp + 02Ch]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne short loc_54c7f6
mov eax, dword ptr [esp + 02Ch]
push 032h
push edi
push offset unk_b73720
push offset unk_b73710
push eax
mov ecx, esi
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
jmp near ptr loc_54c900
loc_54c7f6:
cmp byte ptr [edi + 0144h], 014h
jb near ptr loc_54c900
xor ebx, ebx
mov dword ptr [esp + 01DCh], ebx
mov dword ptr [esp + 01E0h], ebx
movsx ecx, word ptr [esi + 022h]
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov eax, ecx
push ecx
add eax, 0Ch
push eax
lea edx, [esp + 064h]
push edx
mov dword ptr [esp + 01F8h], 1
call near ptr CVector__Sub
mov eax, dword ptr [esi + 014h]
lea ecx, [esp + 068h]
push ecx
push eax
lea edx, [esp + 0150h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 074h], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [edi + 014h]
mov dword ptr [esp + 078h], edx
mov eax, dword ptr [eax + 8]
add esp, 018h
cmp ecx, ebx
mov dword ptr [esp + 064h], eax
lea eax, [ecx + 030h]
jne short loc_54c877
lea eax, [edi + 4]
loc_54c877:
fld dword ptr [esp + 064h]
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 5
jnp short loc_54c8d0
lea edx, [esp + 019Ch]
push edx
push ecx
call near ptr _Z6InvertRK7CMatrixRS_
add esp, 8
push eax
lea ecx, [esp + 01A0h]
call near ptr _ZN7CMatrixaSERKS_
lea eax, [esp + 05Ch]
push eax
lea ecx, [esp + 01A0h]
push ecx
lea edx, [esp + 012Ch]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
add esp, 0Ch
fnstsw ax
test ah, 5
jp short loc_54c8e9
loc_54c8d0:
push 032h
push edi
push offset unk_b73720
push offset unk_b73710
mov ecx, esi
push 042480000h
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
loc_54c8e9:
lea ecx, [esp + 019Ch]
loc_54c8f0:
mov dword ptr [esp + 01ECh], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_54c900:
mov al, byte ptr [edi + 036h]
mov cl, al
and cl, 0F8h
cmp cl, 010h
jne short loc_54c923
and al, 7
or al, 018h
mov byte ptr [edi + 036h], al
and al, 7
cmp al, 2
jne short loc_54c923
push edi
call near ptr _ZN8CCarCtrl26SwitchVehicleToRealPhysicsEP8CVehicle
add esp, 4
loc_54c923:
mov al, byte ptr ds:[_ZN6CWorld12bSecondShiftE]
test al, al
je short loc_54c936
mov byte ptr [esp + 02Bh], 1
jmp near ptr loc_54cf8d
loc_54c936:
mov edx, dword ptr [esp + 018h]
cmp dword ptr [esp + 038h], edx
jle near ptr loc_54cf8d
loc_54c944:
mov al, 1
jmp near ptr loc_54cfc3
loc_54c94b:
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
push offset unk_b73710
mov word ptr [edi + 02Ch], ax
mov edx, dword ptr [esi]
push edi
mov ecx, esi
call dword ptr [edx + 058h]
cmp eax, ebx
mov dword ptr [esp + 038h], eax
jle near ptr loc_54cf8d
mov ecx, dword ptr [esi + 01Ch]
shr ecx, 3
test cl, 1
mov byte ptr [esp + 023h], 0
mov dword ptr [esp + 040h], 0
mov dword ptr [esp + 050h], 0
mov dword ptr [esp + 054h], 0
mov dword ptr [esp + 058h], 0
mov dword ptr [esp + 044h], 0
mov dword ptr [esp + 048h], 0
mov dword ptr [esp + 04Ch], 0
je near ptr loc_54ca83
cmp eax, ebx
jle near ptr loc_54cf8d
mov ebp, offset unk_b73710
mov ebx, eax
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_54c9d0:
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_54ca66
mov al, byte ptr [ebp + 021h]
cmp al, 0Dh
jb short loc_54c9e7
cmp al, 010h
jbe short loc_54ca66
loc_54c9e7:
lea edx, [esp + 044h]
push edx
lea eax, [esp + 054h]
push eax
lea ecx, [esp + 01Ch]
push ecx
push ebp
push edi
mov ecx, esi
call near ptr sub_544d50
test al, al
je short loc_54ca74
mov al, byte ptr [esp + 023h]
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 040h]
inc al
mov byte ptr [esp + 023h], al
fnstsw ax
test ah, 041h
jne short loc_54ca24
mov edx, dword ptr [esp + 014h]
mov dword ptr [esp + 040h], edx
loc_54ca24:
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
jne short loc_54ca51
cmp dword ptr [esi + 0590h], 5
jne short loc_54ca3c
cmp byte ptr [ebp + 023h], 02Bh
je short loc_54ca74
loc_54ca3c:
mov ecx, dword ptr [esp + 014h]
push 03F800000h
push ebp
push edi
push ecx
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
jmp short loc_54ca74
loc_54ca51:
mov edx, dword ptr [esp + 014h]
push 03F800000h
push ebp
push edi
push edx
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
jmp short loc_54ca74
loc_54ca66:
lea eax, [esp + 014h]
push eax
push ebp
push edi
mov ecx, esi
call near ptr _ZN9CPhysical18ApplySoftCollisionEP7CEntityR9CColPointRf
loc_54ca74:
add ebp, 02Ch
dec ebx
jne near ptr loc_54c9d0
jmp near ptr loc_54cd04
loc_54ca83:
cmp eax, ebx
jle near ptr loc_54cf8d
mov ebp, offset unk_b73710
mov dword ptr [esp + 030h], eax
loc_54ca94:
mov al, byte ptr [esp + 013h]
test al, al
jne near ptr loc_54ccb0
mov al, byte ptr [ebp + 021h]
cmp al, 0Dh
jb short loc_54caaf
cmp al, 010h
jbe near ptr loc_54ccb0
loc_54caaf:
lea ecx, [esp + 044h]
push ecx
lea edx, [esp + 054h]
push edx
lea eax, [esp + 01Ch]
push eax
push ebp
push edi
mov ecx, esi
call near ptr sub_544d50
test al, al
je near ptr loc_54ccf2
mov al, byte ptr [esp + 023h]
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 040h]
inc al
mov byte ptr [esp + 023h], al
fnstsw ax
test ah, 041h
jne short loc_54caf0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [esp + 040h], ecx
loc_54caf0:
push ebp
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint
fidiv dword ptr [esp + 038h]
mov dl, byte ptr [esi + 036h]
and dl, 7
cmp dl, 2
fstp dword ptr [esp + 018h]
jne near ptr loc_54cc83
mov eax, dword ptr [esi + 0590h]
mov ebx, 5
cmp eax, ebx
jne short loc_54cb31
cmp byte ptr [ebp + 023h], 02Bh
jne short loc_54cb31
mov dword ptr [esp + 018h], 0
jmp short loc_54cb44
loc_54cb31:
mov eax, dword ptr [esp + 014h]
push 03F800000h
push ebp
push edi
push eax
mov ecx, esi
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
loc_54cb44:
cmp word ptr [esi + 022h], 01B9h
jne short loc_54cb5b
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858cc4]
jmp near ptr loc_54cc59
loc_54cb5b:
cmp dword ptr [esi + 0590h], ebx
jne short loc_54cbb2
fld dword ptr [ebp + 018h]
fcomp dword ptr ds:[unk_858cc8]
fnstsw ax
test ah, 041h
jne near ptr loc_54cc16
movzx ecx, byte ptr [ebp + 023h]
push ecx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 3
je short loc_54cba3
movzx edx, byte ptr [ebp + 023h]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesionGroupEj
cmp eax, 4
jne near ptr loc_54cc5d
loc_54cba3:
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b3c]
jmp near ptr loc_54cc59
loc_54cbb2:
cmp dword ptr [esi + 0594h], 6
je near ptr loc_54cc5d
mov bl, byte ptr [esi + 036h]
shr bl, 3
cmp bl, 5
jne short loc_54cbd9
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b3c]
jmp near ptr loc_54cc59
loc_54cbd9:
mov eax, dword ptr [esi + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 041h
jne short loc_54cc20
lea ecx, [esi + 044h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[PHYSICAL_CAR_FRICTION_SPEED_LIMSQR]
fnstsw ax
test ah, 5
jp short loc_54cc20
lea ecx, [esi + 050h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[PHYSICAL_CAR_FRICTION_TURN_LIMSQR]
fnstsw ax
test ah, 5
jp short loc_54cc20
loc_54cc16:
mov dword ptr [esp + 018h], 0
jmp short loc_54cc5d
loc_54cc20:
cmp bl, 4
je short loc_54cc45
mov eax, dword ptr [esi + 014h]
add eax, 020h
push eax
lea eax, [ebp + 010h]
push eax
call near ptr dotProduct
fcomp dword ptr ds:[unk_863c1c]
add esp, 8
fnstsw ax
test ah, 5
jp short loc_54cc5d
loc_54cc45:
fld dword ptr ds:[PHYSICAL_CAR_FRICTION_MULT]
fdiv dword ptr [esi + 08Ch]
fmul dword ptr [esp + 018h]
fmul dword ptr [esp + 014h]
loc_54cc59:
fstp dword ptr [esp + 018h]
loc_54cc5d:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne short loc_54cc7b
cmp dword ptr [esi + 0594h], 6
jne short loc_54cc7b
fld dword ptr [esp + 018h]
db 0DCh,0C0h ; fadd st(0), st(0)
fstp dword ptr [esp + 018h]
loc_54cc7b:
mov edx, dword ptr [esp + 018h]
push ebp
push edx
jmp short loc_54cce3
loc_54cc83:
fld dword ptr ds:[PHYSICAL_CAR_FRICTION_MULT]
mov eax, dword ptr [esp + 014h]
fmul dword ptr [esp + 018h]
push 03F800000h
push ebp
push edi
fmul dword ptr [esp + 020h]
push eax
mov ecx, esi
fstp dword ptr [esp + 028h]
call near ptr _ZN9CPhysical21SetDamagedPieceRecordEfP7CEntityR9CColPointf
mov ecx, dword ptr [esp + 018h]
push ebp
push ecx
jmp short loc_54cce3
loc_54ccb0:
lea edx, [esp + 014h]
push edx
push ebp
push edi
mov ecx, esi
call near ptr _ZN9CPhysical18ApplySoftCollisionEP7CEntityR9CColPointRf
test al, al
je short loc_54ccf2
cmp byte ptr [ebp + 020h], 03Ch
jne short loc_54ccce
cmp byte ptr [ebp + 023h], 03Ch
je short loc_54ccf2
loc_54ccce:
push ebp
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c16GetAdhesiveLimitER9CColPoint
fstp dword ptr [esp + 024h]
mov eax, dword ptr [esp + 024h]
push ebp
push eax
loc_54cce3:
mov ecx, esi
call near ptr _ZN9CPhysical13ApplyFrictionEfR9CColPoint
test al, al
je short loc_54ccf2
or dword ptr [esi + 01Ch], 8
loc_54ccf2:
mov eax, dword ptr [esp + 030h]
add ebp, 02Ch
dec eax
mov dword ptr [esp + 030h], eax
jne near ptr loc_54ca94
loc_54cd04:
mov al, byte ptr [esp + 023h]
test al, al
jbe near ptr loc_54cf8d
movzx ecx, al
mov dword ptr [esp + 030h], ecx
fild dword ptr [esp + 030h]
fdivr dword ptr ds:[fOne]
fld st(0)
fld dword ptr [esp + 050h]
fmul st(0), st(1)
fld st(1)
fmul dword ptr [esp + 054h]
fstp dword ptr [esp + 0ECh]
fxch st(1)
fmul dword ptr [esp + 058h]
fstp dword ptr [esp + 0F0h]
fadd dword ptr [esi + 044h]
fstp dword ptr [esi + 044h]
fld dword ptr [esp + 0ECh]
fadd dword ptr [esi + 048h]
fstp dword ptr [esi + 048h]
fld dword ptr [esp + 0F0h]
fadd dword ptr [esi + 04Ch]
fstp dword ptr [esi + 04Ch]
fld dword ptr [esp + 044h]
fmul st(0), st(1)
fld st(1)
fmul dword ptr [esp + 048h]
fstp dword ptr [esp + 0104h]
fxch st(1)
fmul dword ptr [esp + 04Ch]
fstp dword ptr [esp + 0108h]
fadd dword ptr [esi + 050h]
fstp dword ptr [esi + 050h]
fld dword ptr [esp + 0104h]
fadd dword ptr [esi + 054h]
fstp dword ptr [esi + 054h]
fld dword ptr [esp + 0108h]
fadd dword ptr [esi + 058h]
fstp dword ptr [esi + 058h]
mov al, byte ptr ds:[_ZN6CWorld22bNoMoreCollisionTorqueE]
test al, al
jne near ptr loc_54cea6
mov al, byte ptr [esi + 036h]
test al, 0F8h
jne near ptr loc_54cea6
and al, 7
cmp al, 2
jne near ptr loc_54cea6
fld dword ptr [esi + 044h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esi + 044h]
fnstsw ax
test ah, 5
jp short loc_54cdda
fchs
loc_54cdda:
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 041h
jne near ptr loc_54cea6
fld dword ptr [esi + 048h]
fcomp dword ptr ds:[fZero]
fld dword ptr [esi + 048h]
fnstsw ax
test ah, 5
jp short loc_54ce00
fchs
loc_54ce00:
fcomp dword ptr ds:[unk_858cc4]
fnstsw ax
test ah, 041h
jne near ptr loc_54cea6
mov eax, dword ptr [esi + 040h]
test ah, 1
jne near ptr loc_54cea6
fild dword ptr [esp + 038h]
lea eax, [esp + 0F4h]
lea ecx, [esp + 0130h]
fstp dword ptr [esp + 024h]
fld dword ptr [esp + 050h]
mov edx, dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c24]
push edx
push eax
push ecx
fdiv dword ptr [esp + 030h]
fsubr dword ptr [esi + 05Ch]
fstp dword ptr [esi + 05Ch]
fld dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858c24]
fdiv dword ptr [esp + 030h]
fsubr dword ptr [esi + 060h]
fstp dword ptr [esi + 060h]
fld dword ptr [esp + 050h]
fmul dword ptr ds:[unk_858ee4]
fstp dword ptr [esp + 0100h]
fld dword ptr [esp + 054h]
fmul dword ptr ds:[unk_858ee4]
fstp dword ptr [esp + 0104h]
fld dword ptr [esp + 058h]
fmul dword ptr ds:[unk_858ee4]
fstp dword ptr [esp + 0108h]
call near ptr _scaleVector
add esp, 0Ch
push eax
lea ecx, [esi + 068h]
call near ptr _vectorOpPlus
loc_54cea6:
mov dl, byte ptr [edi + 036h]
and dl, 7
cmp dl, 4
jne short loc_54cee5
mov al, byte ptr [edi + 0144h]
test al, al
je short loc_54cee5
fld dword ptr [esp + 040h]
fcomp dword ptr ds:[g_blendDist_]
fnstsw ax
test ah, 041h
jne short loc_54cee5
mov eax, dword ptr [esp + 040h]
push 037h
push esi
push offset unk_b73720
push offset unk_b73710
push eax
mov ecx, edi
call near ptr _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
loc_54cee5:
mov al, byte ptr ds:[_ZN6CWorld12bSecondShiftE]
test al, al
je near ptr loc_54c944
mov byte ptr [esp + 02Bh], 1
jmp near ptr loc_54cf8d
loc_54cefc:
mov cx, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
mov word ptr [edi + 02Ch], cx
mov al, byte ptr [esp + 012h]
test al, al
jne short loc_54cf8d
mov edx, dword ptr [esi]
push offset unk_b73710
push edi
mov ecx, esi
call dword ptr [edx + 058h]
test byte ptr [esi + 042h], 1
je short loc_54cf32
mov cl, byte ptr [esp + 029h]
test cl, cl
jne short loc_54cf32
cmp eax, ebx
jg near ptr loc_54c944
loc_54cf32:
cmp eax, ebx
jne short loc_54cf8d
cmp dword ptr [esi + 0128h], edi
jne short loc_54cf8d
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp esi, eax
jne short loc_54cf8d
mov dword ptr [esi + 0128h], ebx
jmp short loc_54cf8d
loc_54cf54:
cmp dword ptr [esi + 0128h], edi
jne short loc_54cf6a
cmp dword ptr [esi + 0FCh], edi
je short loc_54cf6a
mov dword ptr [esi + 0128h], ebx
loc_54cf6a:
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 1
jbe short loc_54cf8d
cmp al, 5
jae short loc_54cf8d
cmp dword ptr [edi + 0128h], esi
jne short loc_54cf8d
cmp dword ptr [edi + 0FCh], esi
je short loc_54cf8d
mov dword ptr [edi + 0128h], ebx
loc_54cf8d:
mov eax, dword ptr [esp + 0E4h]
xor ebx, ebx
cmp eax, ebx
jne near ptr loc_54bb91
mov ecx, dword ptr [esp + 0E0h]
mov ebp, dword ptr [esp + 0A8h]
loc_54cfac:
mov edx, dword ptr [esp + 03Ch]
add edx, 4
cmp ebp, ebx
mov dword ptr [esp + 03Ch], edx
db 0Fh,085h,091h,0EBh,0FFh,0FFh ; jne 0x54bb50
mov al, byte ptr [esp + 02Bh]
loc_54cfc3:
mov ecx, dword ptr [esp + 01E4h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01E0h
ret 8
mov edi, edi
jpt_54BB5D:
dd offset loc_54bb7c
dd offset loc_54bb73
dd offset loc_54bb6d
dd offset loc_54bb64
.text ends
end
