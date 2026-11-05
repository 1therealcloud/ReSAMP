.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z13FindPlayerPedi:near
extern _Z17FindPlayerVehicleib:near
extern _ZN10FxSystem_c11PlayAndKillEv:near
extern _ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP11RwMatrixTagS3_h:near
extern _ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP5RwV3dP11RwMatrixTagh:near
extern _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CObject12TryToExplodeEv:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern _eh_handler_5a0d90:near
extern _miImySmashWall:byte
extern _vectorOpPlus:near
extern dummy_4633E0:near
extern fTrainPlaneLODDistance:byte
extern fZero:byte
extern g_breakMan:byte
extern g_fx:byte
extern g_fxMan:byte
extern sub_506ed0:near
extern sub_5448b0:near
extern sub_59e9b0:near
extern unk_858ca4:byte
extern unk_85ab78:byte
public _ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType
public loc_5a0de4
public loc_5a0de6
public loc_5a0e26
public loc_5a0e5e
public loc_5a0e9d
public loc_5a0ea7
public loc_5a0ebb
public loc_5a0ecb
public loc_5a0f07
public loc_5a0f28
public loc_5a0f66
public loc_5a0f70
public loc_5a0f99
public loc_5a0fe2
public loc_5a1003
public loc_5a1021
public loc_5a1055
public loc_5a107b
public loc_5a10af
public loc_5a10b4
public def_5A0F21
public loc_5a10c3
public loc_5a10d7
public loc_5a10ea
public loc_5a111f
public loc_5a112a
public loc_5a1130
public loc_5a118f
public loc_5a11f8
public loc_5a11fb
public loc_5a1236
public loc_5a1241
public loc_5a1244
public jpt_5A0F21
public loc_5a1270
.text segment byte public use32 'CODE'
_ZN7CObject12ObjectDamageEfP7CVectorS1_P7CEntity11eWeaponType:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_5a0d90
push eax
mov dword ptr fs:[0], esp
sub esp, 0B8h
push esi
mov esi, ecx
test byte ptr [esi + 01Ch], 1
db 0Fh,084h,08Ch,04h,00h,00h ; je 0x5a1244
push ebx
mov ebx, dword ptr [esp + 0E0h]
cmp ebx, 037h
push ebp
push edi
mov edi, dword ptr [esp + 0E4h]
jne short loc_5a0de4
xor ebp, ebp
cmp edi, ebp
je short loc_5a0de6
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_5a0de6
mov ebx, 032h
jmp short loc_5a0de6
loc_5a0de4:
xor ebp, ebp
loc_5a0de6:
push ebp
push ebx
mov ecx, esi
call near ptr sub_5448b0
test al, al
db 0Fh,084h,04Ah,04h,00h,00h ; je 0x5a1241
mov ecx, dword ptr [esi + 0160h]
fld dword ptr [esp + 0D8h]
fmul dword ptr [ecx + 018h]
fsubr dword ptr [esi + 0154h]
fst dword ptr [esi + 0154h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5a0e26
mov dword ptr [esi + 0154h], ebp
loc_5a0e26:
mov al, byte ptr [esi + 0144h]
test al, al
db 0Fh,084h,0Dh,04h,00h,00h ; je 0x5a1241
test dword ptr [esi + 040h], 0400000h
je short loc_5a0e5e
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp edi, eax
je short loc_5a0e5e
push ebp
push -1
call near ptr _Z17FindPlayerVehicleib
add esp, 8
cmp edi, eax
db 0Fh,085h,0E3h,03h,00h,00h ; jne 0x5a1241
loc_5a0e5e:
movsx edx, word ptr [esi + 022h]
movzx eax, word ptr ds:[_miImySmashWall]
cmp edx, eax
jne short loc_5a0ebb
cmp edi, ebp
db 0Fh,084h,0CCh,03h,00h,00h ; je 0x5a1241
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
jne short loc_5a0e9d
mov eax, dword ptr [edi + 046Ch]
test ah, 1
db 0Fh,084h,0B4h,03h,00h,00h ; je 0x5a1241
mov eax, dword ptr [edi + 058Ch]
cmp eax, ebp
db 0Fh,084h,0A6h,03h,00h,00h ; je 0x5a1241
jmp short loc_5a0ea7
loc_5a0e9d:
cmp al, 2
db 0Fh,085h,09Ch,03h,00h,00h ; jne 0x5a1241
mov eax, edi
loc_5a0ea7:
cmp eax, ebp
db 0Fh,084h,092h,03h,00h,00h ; je 0x5a1241
cmp word ptr [eax + 022h], 0259h
db 0Fh,085h,086h,03h,00h,00h ; jne 0x5a1241
loc_5a0ebb:
cmp edi, ebp
je short loc_5a0ecb
cmp word ptr [edi + 022h], 0212h
db 0Fh,084h,076h,03h,00h,00h ; je 0x5a1241
loc_5a0ecb:
mov ecx, dword ptr [esi + 0160h]
fld dword ptr [esp + 0D8h]
mov byte ptr [esi + 0148h], bl
fmul dword ptr [ecx + 018h]
xor edi, edi
fcomp dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 041h
je short loc_5a0f07
fld dword ptr [esi + 0154h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
db 0Fh,08Ah,0BCh,01h,00h,00h ; jp 0x5a10c3
loc_5a0f07:
movzx eax, byte ptr [esi + 0144h]
dec eax
cmp eax, 0C9h
db 0Fh,087h,09Dh,01h,00h,00h ; ja 0x5a10b7
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x5a1270]
dd offset loc_5a1270
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x5a125c]
dd offset jpt_5A0F21
loc_5a0f28:
mov eax, dword ptr [ecx + 038h]
fld dword ptr [esp + 0D8h]
mov dword ptr [esp + 010h], eax
mov edx, dword ptr [ecx + 03Ch]
mov dword ptr [esp + 014h], edx
mov eax, dword ptr [ecx + 040h]
mov dword ptr [esp + 018h], eax
fmul dword ptr [ecx + 018h]
fld dword ptr [ecx + 034h]
fmul dword ptr ds:[fTrainPlaneLODDistance]
fcompp
fnstsw ax
test ah, 5
jp short loc_5a0f66
mov ecx, dword ptr [ecx + 044h]
push 1
push ecx
lea edx, [esp + 018h]
push edx
jmp short loc_5a0f70
loc_5a0f66:
mov eax, dword ptr [ecx + 044h]
push ebp
push eax
lea ecx, [esp + 018h]
push ecx
loc_5a0f70:
mov ecx, offset g_breakMan
push esi
call near ptr sub_59e9b0
mov edx, dword ptr [esi + 01Ch]
and edx, 0FFFFFF7Eh
mov ecx, esi
mov dword ptr [esi + 01Ch], edx
call near ptr dummy_4633E0
test al, al
jne short loc_5a0f99
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5a0f99:
mov edx, dword ptr [esi + 01Ch]
mov ecx, dword ptr [esi + 040h]
mov eax, dword ptr [esi + 0140h]
or edx, 4
or ecx, 0800000h
mov dword ptr [esi + 01Ch], edx
mov edx, dword ptr [esi]
mov dword ptr [esi + 040h], ecx
or eax, 0400h
mov ecx, esi
mov dword ptr [esi + 044h], ebp
mov dword ptr [esi + 048h], ebp
mov dword ptr [esi + 04Ch], ebp
mov dword ptr [esi + 050h], ebp
mov dword ptr [esi + 054h], ebp
mov dword ptr [esi + 058h], ebp
mov dword ptr [esi + 0140h], eax
call dword ptr [edx + 020h]
mov edi, 1
jmp near ptr def_5A0F21
loc_5a0fe2:
mov eax, dword ptr [esi + 01Ch]
mov ebx, 0200h
db 085h,0C3h ; test ebx, eax
jne near ptr loc_5a10b4
mov eax, dword ptr [esi]
mov ecx, esi
mov edi, 1
call dword ptr [eax + 020h]
jmp near ptr loc_5a10b4
loc_5a1003:
mov edx, dword ptr [esi + 01Ch]
and edx, 0FFFFFF7Eh
mov ecx, esi
mov dword ptr [esi + 01Ch], edx
call near ptr dummy_4633E0
test al, al
jne short loc_5a1021
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5a1021:
mov ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 040h]
mov edx, dword ptr [esi]
or ecx, 4
mov dword ptr [esi + 01Ch], ecx
or eax, 0800000h
mov ecx, esi
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], ebp
mov dword ptr [esi + 048h], ebp
mov dword ptr [esi + 04Ch], ebp
mov dword ptr [esi + 050h], ebp
mov dword ptr [esi + 054h], ebp
mov dword ptr [esi + 058h], ebp
call dword ptr [edx + 020h]
mov edi, 1
jmp short def_5A0F21
loc_5a1055:
mov eax, dword ptr [esi + 01Ch]
mov ebx, 0200h
db 085h,0C3h ; test ebx, eax
mov ecx, esi
je short loc_5a10af
and eax, 0FFFFFF7Eh
mov dword ptr [esi + 01Ch], eax
call near ptr dummy_4633E0
test al, al
jne short loc_5a107b
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5a107b:
mov ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 040h]
or ecx, 4
or eax, 0800000h
mov dword ptr [esi + 01Ch], ecx
mov dword ptr [esi + 040h], eax
mov eax, dword ptr [esi]
mov ecx, esi
mov dword ptr [esi + 044h], ebp
mov dword ptr [esi + 048h], ebp
mov dword ptr [esi + 04Ch], ebp
mov dword ptr [esi + 050h], ebp
mov dword ptr [esi + 054h], ebp
mov dword ptr [esi + 058h], ebp
call dword ptr [eax + 020h]
mov edi, 1
jmp short def_5A0F21
loc_5a10af:
mov edx, dword ptr [esi]
call dword ptr [edx + 020h]
loc_5a10b4:
or dword ptr [esi + 01Ch], ebx
def_5A0F21:
test byte ptr [esi + 01Ch], 081h
jne short loc_5a10c3
mov dword ptr [esi + 0154h], ebp
loc_5a10c3:
xor bl, bl
cmp edi, 1
jne short loc_5a10ea
mov ecx, esi
call near ptr _ZN7CObject12TryToExplodeEv
test al, al
je short loc_5a10d7
mov bl, 1
loc_5a10d7:
push esi
mov ecx, offset AudioEngine
call near ptr sub_506ed0
test bl, bl
jne near ptr loc_5a1241
loc_5a10ea:
mov ecx, dword ptr [esi + 0160h]
mov al, byte ptr [ecx + 020h]
test al, al
jbe near ptr loc_5a1241
cmp al, 3
je short loc_5a1130
cmp edi, ebp
jne short loc_5a111f
cmp al, 1
jne near ptr loc_5a1241
fld dword ptr [esp + 0D8h]
fcomp dword ptr ds:[unk_858ca4]
fnstsw ax
test ah, 041h
jmp short loc_5a112a
loc_5a111f:
cmp edi, 1
jne near ptr loc_5a1241
cmp al, 2
loc_5a112a:
jne near ptr loc_5a1241
loc_5a1130:
fld dword ptr [ecx + 024h]
fcomp dword ptr ds:[unk_85ab78]
fnstsw ax
test ah, 5
jp short loc_5a118f
mov eax, dword ptr [esp + 0DCh]
cmp eax, ebp
je near ptr loc_5a1241
mov ecx, dword ptr [esp + 0E0h]
push ecx
push eax
lea edx, [esp + 090h]
push edx
mov ecx, offset g_fx
call near ptr _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_
mov ecx, dword ptr [esi + 0160h]
mov edx, dword ptr [ecx + 030h]
push ebp
push ebp
lea eax, [esp + 090h]
push eax
push edx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP11RwMatrixTagS3_h
mov esi, eax
jmp near ptr loc_5a1236
loc_5a118f:
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 044h]
call near ptr _ZN7CMatrixC2ERKS_
mov eax, dword ptr [esi + 0160h]
mov ecx, dword ptr [eax + 024h]
add eax, 024h
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 044h]
mov dword ptr [esp + 034h], eax
push edx
lea eax, [esp + 03Ch]
push eax
mov dword ptr [esp + 0DCh], ebp
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 030h], eax
mov eax, dword ptr [esi + 014h]
add esp, 0Ch
cmp eax, ebp
je short loc_5a11f8
add eax, 030h
jmp short loc_5a11fb
loc_5a11f8:
lea eax, [esi + 4]
loc_5a11fb:
push eax
lea ecx, [esp + 020h]
call near ptr _vectorOpPlus
mov edx, dword ptr [esi + 0160h]
mov eax, dword ptr [edx + 030h]
push ebp
push ebp
lea ecx, [esp + 024h]
push ecx
push eax
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEP12FxSystemBP_cP5RwV3dP11RwMatrixTagh
lea ecx, [esp + 040h]
mov esi, eax
mov dword ptr [esp + 0D0h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_5a1236:
cmp esi, ebp
je short loc_5a1241
mov ecx, esi
call near ptr _ZN10FxSystem_c11PlayAndKillEv
loc_5a1241:
pop edi
pop ebp
pop ebx
loc_5a1244:
mov ecx, dword ptr [esp + 0BCh]
pop esi
mov dword ptr fs:[0], ecx
add esp, 0C4h
ret 014h
jpt_5A0F21:
dd offset loc_5a0fe2
dd offset loc_5a1003
dd offset loc_5a1055
dd offset loc_5a0f28
dd offset def_5A0F21
loc_5a1270:
db 00h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,01h,02h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h,04h
db 04h,04h,04h,04h,04h,04h,04h,03h,04h,03h,090h,090h,090h,090h,090h,090h
.text ends
end
