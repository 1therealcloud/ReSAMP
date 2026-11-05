.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlayerPed__ReApplyMoveAnims:near
extern _Z13FindPlayerPedi:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix:near
extern _ZN4CPed14AddWeaponModelEi:near
extern _ZN4CPed17RemoveWeaponModelEi:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZN7CMatrixpLERKS_:near
extern _eh_handler_45ca70:near
extern fOne:byte
extern sub_45af40:near
extern sub_45b4d0:near
extern unk_858c58:byte
extern unk_859c44:byte
extern unk_8e4cd0:byte
extern unk_97f67c:byte
public _ZN7CReplay16ProcessPedUpdateEP4CPedfP22CAddressInReplayBuffer
public loc_45cb6a
public loc_45cb88
public loc_45cb92
public loc_45cbb9
public loc_45cbc6
public loc_45cbdd
public loc_45cbe0
public loc_45cc07
public loc_45cca2
public loc_45ccac
public loc_45ccee
.text segment byte public use32 'CODE'
_ZN7CReplay16ProcessPedUpdateEP4CPedfP22CAddressInReplayBuffer:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_45ca70
push eax
mov eax, dword ptr [esp + 018h]
mov dword ptr fs:[0], esp
mov edx, dword ptr [eax]
sub esp, 094h
push ebx
push esi
mov esi, dword ptr [esp + 0ACh]
push edi
mov edi, dword ptr [eax + 4]
xor ebx, ebx
add edi, edx
cmp esi, ebx
je near ptr loc_45ccee
movsx eax, byte ptr [edi + 2]
mov dword ptr [esp + 0Ch], eax
push ebp
mov dword ptr [esp + 054h], ebx
fild dword ptr [esp + 010h]
mov dword ptr [esp + 058h], ebx
fmul dword ptr ds:[unk_859c44]
fstp dword ptr [esi + 0558h]
movsx ecx, byte ptr [edi + 2]
mov dword ptr [esp + 010h], ecx
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_859c44]
fstp dword ptr [esi + 055Ch]
lea edx, [esp + 014h]
push edx
lea ecx, [edi + 018h]
mov dword ptr [esp + 0B0h], ebx
call near ptr _ZN27CCompressedMatrixNotAligned24DecompressIntoFullMatrixER7CMatrix
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esp + 060h]
call near ptr _ZN7CMatrixC2ERKS_
fld dword ptr ds:[fOne]
fsub dword ptr [esp + 0B8h]
push ecx
lea ecx, [esp + 060h]
mov byte ptr [esp + 0B0h], 1
fstp dword ptr [esp]
call near ptr sub_45af40
mov eax, dword ptr [esp + 0B8h]
push eax
lea ecx, [esp + 018h]
call near ptr sub_45af40
lea ecx, [esp + 014h]
push ecx
lea ecx, [esp + 060h]
call near ptr _ZN7CMatrixpLERKS_
mov ecx, dword ptr [esi + 014h]
lea edx, [esp + 05Ch]
push edx
call near ptr _ZN7CMatrixaSERKS_
cmp byte ptr [edi + 3], bl
lea ebp, [esi + 058Ch]
je short loc_45cbc6
mov ecx, dword ptr [ebp]
cmp ecx, ebx
je short loc_45cb6a
push ebp
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_45cb6a:
movzx eax, byte ptr [edi + 3]
mov ecx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov eax, dword ptr [eax*4 + unk_97f67c]
mov edx, dword ptr [ecx + 4]
test byte ptr [eax + edx*1], 080h
je short loc_45cb88
xor eax, eax
jmp short loc_45cb92
loc_45cb88:
mov edx, dword ptr [ecx]
imul eax, eax, 0A18h
add eax, edx
loc_45cb92:
cmp eax, ebx
mov dword ptr [ebp], eax
je short loc_45cbe0
push ebp
mov ecx, eax
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
cmp byte ptr [edi + 3], bl
mov eax, dword ptr [esi + 046Ch]
je short loc_45cbb9
or eax, 0100h
mov dword ptr [esi + 046Ch], eax
jmp short loc_45cbe0
loc_45cbb9:
and eax, 0FFFFFEFFh
mov dword ptr [esi + 046Ch], eax
jmp short loc_45cbe0
loc_45cbc6:
and dword ptr [esi + 046Ch], 0FFFFFEFFh
mov ecx, dword ptr [ebp]
cmp ecx, ebx
je short loc_45cbdd
push ebp
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_45cbdd:
mov dword ptr [ebp], ebx
loc_45cbe0:
movsx eax, word ptr [edi + 02Eh]
cmp eax, dword ptr [esi + 04D4h]
je short loc_45cc07
push -1
mov dword ptr [esi + 04D4h], eax
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp esi, eax
jne short loc_45cc07
mov ecx, esi
call near ptr CPlayerPed__ReApplyMoveAnims
loc_45cc07:
movzx eax, byte ptr [edi + 031h]
mov edx, dword ptr [esi + 01Ch]
shl eax, 7
xor eax, edx
and eax, 080h
mov ebp, edx
xor ebp, eax
mov dword ptr [esi + 01Ch], ebp
movzx eax, byte ptr [edi + 031h]
shl eax, 01Dh
mov ecx, ebp
xor eax, ecx
and eax, 040000000h
xor eax, ecx
mov dword ptr [esi + 01Ch], eax
movzx ecx, byte ptr [edi + 031h]
movzx edx, byte ptr [edi + 031h]
shl ecx, 01Dh
xor ecx, eax
and ecx, 07FFFFFFFh
shl edx, 01Dh
xor ecx, edx
mov dword ptr [esi + 01Ch], ecx
movzx eax, byte ptr [edi + 030h]
mov dword ptr [esp + 010h], eax
lea ecx, [edi + 4]
push ecx
fild dword ptr [esp + 014h]
push esi
fmul dword ptr ds:[unk_858c58]
fstp dword ptr [esi + 012Ch]
call near ptr sub_45b4d0
add esp, 8
push -1
mov ecx, esi
call near ptr _ZN4CPed17RemoveWeaponModelEi
mov di, word ptr [edi + 02Ch]
cmp di, -1
pop ebp
je short loc_45ccac
movsx eax, di
lea edx, [eax + eax*4]
cmp byte ptr [edx*4 + unk_8e4cd0], 1
jne short loc_45cca2
push eax
mov ecx, esi
call near ptr _ZN4CPed14AddWeaponModelEi
jmp short loc_45ccac
loc_45cca2:
push ebx
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_45ccac:
mov al, byte ptr ds:[_ZN5CGame8currAreaE]
push esi
mov byte ptr [esi + 02Fh], al
call near ptr _ZN6CWorld6RemoveEP7CEntity
push esi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 8
lea ecx, [esp + 058h]
mov byte ptr [esp + 0A8h], bl
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 010h]
mov dword ptr [esp + 0A8h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
mov eax, dword ptr [esp + 0B8h]
loc_45ccee:
mov ecx, dword ptr [eax]
add ecx, 034h
pop edi
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 09Ch]
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0A0h
ret
db 090h,090h,090h
.text ends
end
