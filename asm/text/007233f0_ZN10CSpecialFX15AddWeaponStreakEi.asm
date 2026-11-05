.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _ZN18CMotionBlurStreaks14RegisterStreakEjhhhh7CVectorS0_:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _atexit:near
extern _eh_handler_7233f0:near
extern unk_c803e8:byte
extern unk_c80428:byte
extern unk_c8042c:byte
extern unk_c80430:byte
extern unknown_libname_209:near
public _ZN10CSpecialFX15AddWeaponStreakEi
public loc_723445
public loc_723564
public loc_723642
public loc_72371b
public loc_72372f
.text segment byte public use32 'CODE'
_ZN10CSpecialFX15AddWeaponStreakEi:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_7233f0
push eax
mov al, byte ptr ds:[unk_c80430]
mov dword ptr fs:[0], esp
sub esp, 090h
test al, 1
push esi
jne short loc_723445
mov edx, dword ptr ds:[unk_c80430]
or edx, 1
push offset unknown_libname_209
mov dword ptr ds:[unk_c80430], edx
mov dword ptr ds:[unk_c80428], 0
mov dword ptr ds:[unk_c8042c], 0
call near ptr _atexit
add esp, 4
loc_723445:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
test eax, eax
je near ptr loc_72372f
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 04F4h]
add esp, 4
test ecx, ecx
je near ptr loc_72372f
push -1
call near ptr _Z13FindPlayerPedi
mov esi, dword ptr [eax + 04F4h]
mov eax, dword ptr [esp + 0A8h]
add esp, 4
cmp eax, 5
jne near ptr loc_723564
mov eax, dword ptr [esi + 4]
push 0
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push eax
lea ecx, [esp + 054h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
lea ecx, [esp + 04Ch]
push ecx
mov ecx, offset unk_c803e8
mov dword ptr [esp + 0A0h], 0
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 04Ch]
mov dword ptr [esp + 09Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
lea edx, [esp + 010h]
push edx
lea eax, [esp + 8]
push offset unk_c803e8
push eax
mov dword ptr [esp + 01Ch], 03CA3D70Ah
mov dword ptr [esp + 020h], 03D4CCCCDh
mov dword ptr [esp + 024h], 03D8F5C29h
call near ptr _ZmlRK7CMatrixRK7CVector
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 02Ch]
push offset unk_c803e8
push edx
mov dword ptr [esp + 028h], 03E7BE76Dh
mov dword ptr [esp + 02Ch], 03D051EB8h
mov dword ptr [esp + 030h], 03F4BC6A8h
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
add esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 024h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
jmp near ptr loc_72371b
loc_723564:
cmp eax, 2
jne near ptr loc_723642
mov ecx, dword ptr [esi + 4]
push 0
push ecx
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push eax
lea ecx, [esp + 054h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
lea edx, [esp + 04Ch]
push edx
mov ecx, offset unk_c803e8
mov dword ptr [esp + 0A0h], 1
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 04Ch]
mov dword ptr [esp + 09Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
lea eax, [esp + 4]
push eax
lea ecx, [esp + 014h]
push offset unk_c803e8
push ecx
mov dword ptr [esp + 010h], 03CA3D70Ah
mov dword ptr [esp + 014h], 03D4CCCCDh
mov dword ptr [esp + 018h], 03D8F5C29h
call near ptr _ZmlRK7CMatrixRK7CVector
lea edx, [esp + 010h]
push edx
lea eax, [esp + 02Ch]
push offset unk_c803e8
push eax
mov dword ptr [esp + 01Ch], 0BD5D2F1Bh
mov dword ptr [esp + 020h], 03D051EB8h
mov dword ptr [esp + 024h], 03F4BC6A8h
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [esp + 034h]
mov eax, dword ptr [esp + 038h]
add esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 030h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 020h]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 030h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
jmp near ptr loc_72371b
loc_723642:
cmp eax, 8
jne near ptr loc_72372f
mov edx, dword ptr [esi + 4]
push 0
push edx
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 4
push eax
lea ecx, [esp + 054h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
lea eax, [esp + 04Ch]
push eax
mov ecx, offset unk_c803e8
mov dword ptr [esp + 0A0h], 2
call near ptr _ZN7CMatrixaSERKS_
lea ecx, [esp + 04Ch]
mov dword ptr [esp + 09Ch], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 4]
push ecx
lea edx, [esp + 038h]
push offset unk_c803e8
push edx
mov dword ptr [esp + 010h], 03CA3D70Ah
mov dword ptr [esp + 014h], 03D4CCCCDh
mov dword ptr [esp + 018h], 03D8F5C29h
call near ptr _ZmlRK7CMatrixRK7CVector
lea eax, [esp + 034h]
push eax
lea ecx, [esp + 050h]
push offset unk_c803e8
push ecx
mov dword ptr [esp + 040h], 03DC49BA6h
mov dword ptr [esp + 044h], 0BC8F5C29h
mov dword ptr [esp + 048h], 03F8C49BAh
call near ptr _ZmlRK7CMatrixRK7CVector
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 05Ch]
add esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 054h]
mov dword ptr [edx + 4], ecx
mov dword ptr [edx + 8], eax
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 044h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 054h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
loc_72371b:
push 0FFh
push 064h
push 064h
push 064h
push esi
call near ptr _ZN18CMotionBlurStreaks14RegisterStreakEjhhhh7CVectorS0_
add esp, 02Ch
loc_72372f:
mov ecx, dword ptr [esp + 094h]
mov dword ptr fs:[0], ecx
pop esi
add esp, 09Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
