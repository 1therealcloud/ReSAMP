.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10FxSystem_c11PlayAndKillEv:near
extern _ZN10FxSystem_c16CopyParentMatrixEv:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN11FxManager_c16FxRwMatrixCreateEv:near
extern _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:near
extern _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_:near
extern aTank_fire:byte
extern g_fxMan:byte
extern unk_85a6e8:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN4Fx_c15TriggerTankFireER7CVectorS1_
public loc_4a0fb5
public loc_4a0fba
public loc_4a104f
public loc_4a105b
.text segment byte public use32 'CODE'
_ZN4Fx_c15TriggerTankFireER7CVectorS1_:
mov eax, dword ptr ds:[unk_b6f03c]
sub esp, 0Ch
test eax, eax
push ebx
push edi
mov ebx, ecx
je short loc_4a0fb5
add eax, 030h
jmp short loc_4a0fba
loc_4a0fb5:
mov eax, offset unk_b6f02c
loc_4a0fba:
mov edi, dword ptr [esp + 018h]
fld dword ptr [eax]
fsub dword ptr [edi]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fld st(2)
fmul st(0), st(3)
fld st(1)
fmul st(0), st(2)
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
je short loc_4a105b
push esi
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov esi, eax
mov eax, dword ptr [esp + 020h]
push eax
push edi
push esi
mov ecx, ebx
call near ptr _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_
push 0
push esi
lea ecx, [esp + 014h]
push ecx
push offset aTank_fire
mov ecx, offset g_fxMan
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov edi, eax
test edi, edi
je short loc_4a104f
mov ecx, edi
call near ptr _ZN10FxSystem_c16CopyParentMatrixEv
mov ecx, edi
call near ptr _ZN10FxSystem_c11PlayAndKillEv
loc_4a104f:
push esi
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
pop esi
loc_4a105b:
pop edi
pop ebx
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
