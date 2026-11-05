.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwMatrixCreatev:near
extern _Z15RwMatrixDestroyP11RwMatrixTag:near
extern _ZN10FxSystem_c12SetConstTimeEhf:near
extern _ZN10FxSystem_c16CopyParentMatrixEv:near
extern _ZN10FxSystem_c17SetMustCreatePrtsEh:near
extern _ZN10FxSystem_c4KillEv:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_:near
extern aExtinguisher_0:byte
extern aFlamethrower:byte
extern aSpraycan_0:byte
extern g_fx:byte
extern g_fxMan:byte
extern unk_872c38:byte
extern unk_872c3c:byte
extern unk_872c40:byte
extern unk_872c48:byte
extern unk_872c4c:byte
extern unk_872c54:byte
extern unk_872c58:byte
extern unk_872c5c:byte
public _ZN7CWeapon14DoWeaponEffectE7CVectorS0_
public loc_73e6c6
public loc_73e6e6
public loc_73e712
public loc_73e716
public loc_73e78c
public loc_73e79b
public loc_73e7ac
public loc_73e7d3
public loc_73e7eb
.text segment byte public use32 'CODE'
_ZN7CWeapon14DoWeaponEffectE7CVectorS0_:
sub esp, 02Ch
push esi
mov esi, ecx
mov eax, dword ptr [esi]
cmp eax, 025h
push edi
jne short loc_73e6c6
mov eax, dword ptr ds:[aFlamethrower]
mov ecx, dword ptr ds:[unk_872c54]
mov edx, dword ptr ds:[unk_872c58]
mov dword ptr [esp + 014h], eax
mov al, byte ptr ds:[unk_872c5c]
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
mov byte ptr [esp + 020h], al
jmp short loc_73e716
loc_73e6c6:
cmp eax, 029h
jne short loc_73e6e6
mov ecx, dword ptr ds:[aSpraycan_0]
mov al, byte ptr ds:[unk_872c4c]
mov edx, dword ptr ds:[unk_872c48]
mov dword ptr [esp + 014h], ecx
mov byte ptr [esp + 01Ch], al
jmp short loc_73e712
loc_73e6e6:
cmp eax, 02Ah
jne near ptr loc_73e7d3
mov ecx, dword ptr ds:[aExtinguisher_0]
mov eax, dword ptr ds:[unk_872c3c]
mov edx, dword ptr ds:[unk_872c38]
mov dword ptr [esp + 014h], ecx
mov cl, byte ptr ds:[unk_872c40]
mov dword ptr [esp + 01Ch], eax
mov byte ptr [esp + 020h], cl
loc_73e712:
mov dword ptr [esp + 018h], edx
loc_73e716:
mov eax, dword ptr [esi + 018h]
test eax, eax
jne near ptr loc_73e7ac
call near ptr _Z14RwMatrixCreatev
mov edi, eax
lea edx, [esp + 044h]
push edx
lea eax, [esp + 03Ch]
push eax
push edi
mov ecx, offset g_fx
call near ptr _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_
push 0
push edi
lea ecx, [esp + 010h]
push ecx
lea edx, [esp + 020h]
push edx
mov ecx, offset g_fxMan
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_73e79b
mov ecx, eax
call near ptr _ZN10FxSystem_c16CopyParentMatrixEv
mov ecx, dword ptr [esi + 018h]
call near ptr _ZN10FxSystem_c4PlayEv
mov ecx, dword ptr [esi + 018h]
push 1
call near ptr _ZN10FxSystem_c17SetMustCreatePrtsEh
loc_73e78c:
mov ecx, dword ptr [esi + 018h]
push 03F800000h
push 1
call near ptr _ZN10FxSystem_c12SetConstTimeEhf
loc_73e79b:
push edi
call near ptr _Z15RwMatrixDestroyP11RwMatrixTag
add esp, 4
pop edi
pop esi
add esp, 02Ch
ret 018h
loc_73e7ac:
call near ptr _Z14RwMatrixCreatev
mov edi, eax
lea eax, [esp + 044h]
push eax
lea ecx, [esp + 03Ch]
push ecx
push edi
mov ecx, offset g_fx
call near ptr _ZN4Fx_c16CreateMatFromVecEP11RwMatrixTagP7CVectorS3_
mov ecx, dword ptr [esi + 018h]
push edi
call near ptr _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag
jmp short loc_73e78c
loc_73e7d3:
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je short loc_73e7eb
cmp eax, 012h
je short loc_73e7eb
call near ptr _ZN10FxSystem_c4KillEv
mov dword ptr [esi + 018h], 0
loc_73e7eb:
pop edi
pop esi
add esp, 02Ch
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
