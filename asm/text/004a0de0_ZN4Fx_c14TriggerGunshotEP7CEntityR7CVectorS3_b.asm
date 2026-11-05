.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11Multiply3x3RK7CVectorRK7CMatrix:near
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN10FxSystem_c11PlayAndKillEv:near
extern _ZN10FxSystem_c16CopyParentMatrixEv:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN11FxManager_c16FxRwMatrixCreateEv:near
extern _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:near
extern _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern aGunflash:byte
extern aGunsmoke:byte
extern g_fxMan:byte
extern unk_85a6e8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c14TriggerGunshotEP7CEntityR7CVectorS3_b
public loc_4a0df5
public loc_4a0dfa
public loc_4a0e52
public loc_4a0ea9
public loc_4a0ee6
public loc_4a0f1a
public loc_4a0f4e
public loc_4a0f55
public loc_4a0f7d
public loc_4a0f84
public loc_4a0f93
public loc_4a0f95
.text segment byte public use32 'CODE'
_ZN4Fx_c14TriggerGunshotEP7CEntityR7CVectorS3_b:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 024h
test eax, eax
push esi
push edi
mov edi, ecx
je short loc_4a0df5
add eax, 030h
jmp short loc_4a0dfa
loc_4a0df5:
mov eax, offset unk_b6f02c
loc_4a0dfa:
mov esi, dword ptr [esp + 034h]
fld dword ptr [eax]
fsub dword ptr [esi]
fld dword ptr [eax + 4]
fsub dword ptr [esi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [esi + 8]
fld st(0)
fmul st(0), st(1)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_85a6e8]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_4a0f95
push ebx
mov ebx, dword ptr [esp + 034h]
push ebp
xor ebp, ebp
test ebx, ebx
je near ptr loc_4a0ee6
mov edi, dword ptr [ebx + 014h]
test edi, edi
lea eax, [edi + 030h]
jne short loc_4a0e52
lea eax, [ebx + 4]
loc_4a0e52:
test edi, edi
fld dword ptr [esi]
fsub dword ptr [eax]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 020h]
fld dword ptr [esi + 8]
mov ecx, dword ptr [esp + 020h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 014h], ecx
fstp dword ptr [esp + 024h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 024h], edx
jne short loc_4a0ea9
mov ecx, ebx
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [ebx + 014h]
push eax
lea ecx, [ebx + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_4a0ea9:
mov eax, dword ptr [ebx + 014h]
push eax
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 030h]
push edx
call near ptr _Z11Multiply3x3RK7CVectorRK7CMatrix
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [ebx + 018h]
add esp, 0Ch
test eax, eax
je near ptr loc_4a0f93
mov esi, dword ptr [eax + 4]
add esi, 010h
jmp short loc_4a0f1a
loc_4a0ee6:
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ecx, dword ptr [esp + 040h]
push ecx
mov ebp, eax
push esi
push ebp
mov ecx, edi
call near ptr _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 010h], 0
mov esi, ebp
loc_4a0f1a:
test esi, esi
je short loc_4a0f84
mov al, byte ptr [esp + 044h]
test al, al
je short loc_4a0f55
push 0
push esi
lea edx, [esp + 018h]
push edx
push offset aGunflash
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov edi, eax
test edi, edi
je short loc_4a0f55
test ebx, ebx
jne short loc_4a0f4e
mov ecx, edi
call near ptr _ZN10FxSystem_c16CopyParentMatrixEv
loc_4a0f4e:
mov ecx, edi
call near ptr _ZN10FxSystem_c11PlayAndKillEv
loc_4a0f55:
push 0
push esi
lea eax, [esp + 018h]
push eax
push offset aGunsmoke
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov esi, eax
test esi, esi
je short loc_4a0f84
test ebx, ebx
jne short loc_4a0f7d
mov ecx, esi
call near ptr _ZN10FxSystem_c16CopyParentMatrixEv
loc_4a0f7d:
mov ecx, esi
call near ptr _ZN10FxSystem_c11PlayAndKillEv
loc_4a0f84:
test ebp, ebp
je short loc_4a0f93
push ebp
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
loc_4a0f93:
pop ebp
pop ebx
loc_4a0f95:
pop edi
pop esi
add esp, 024h
ret 010h
db 090h,090h,090h
.text ends
end
