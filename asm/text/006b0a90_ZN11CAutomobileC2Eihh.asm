.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MI_HYDRAULICS:byte
extern _Pi:byte
extern _Z14GetFirstObjectP7RwFrame:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CAutomobile20SetupSuspensionLinesEv:near
extern _ZN14CBouncingPanel8SetPanelEssf:near
extern _ZN14CDamageManager13SetDoorStatusE6eDoorsj:near
extern _ZN14CDamageManager17ResetDamageStatusEv:near
extern _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame:near
extern _ZN16cHandlingDataMgr16GetFlyingPointerEh:near
extern _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i:near
extern _ZN21CAEVehicleAudioEntity10InitialiseEP7CEntity:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
extern _ZN7CMatrixC2EP11RwMatrixTagb:near
extern _ZN7CMatrixD2Ev:near
extern _ZN8CVehicle13SetModelIndexEj:near
extern _ZN8CVehicle17AddVehicleUpgradeEi:near
extern _ZN8CVehicleC2Eh:near
extern _ZNK7CMatrix8UpdateRWEv:near
extern _ZNK8CVehicle23IsLawEnforcementVehicleEv:near
extern _ZTV11CAutomobile:byte
extern _eh_handler_6b0a90:near
extern _eh_unwind_629080_8:near
extern _minusPi:byte
extern _rand:near
extern mod_HandlingManager:byte
extern taxiLightFlag:byte
extern unk_858b10:byte
extern unk_858b1c:byte
extern unk_858b38:byte
extern unk_858b8c:byte
extern unk_858c58:byte
extern unk_858c7c:byte
extern unk_870fcc:byte
extern unk_870fd4:byte
extern unk_870fd8:byte
extern unk_c2b9dc:byte
public _ZN11CAutomobileC2Eihh
public loc_6b0b00
public loc_6b0b5d
public loc_6b0b60
public loc_6b0bdc
public loc_6b0c5b
public loc_6b0c6e
public loc_6b0c7e
public loc_6b0c8d
public loc_6b0cd0
public loc_6b0cdc
public loc_6b0d50
public loc_6b0d8a
public loc_6b0da4
public loc_6b0db1
public loc_6b0de1
public loc_6b0df4
public loc_6b0e15
public loc_6b0e2e
public loc_6b0e3f
public loc_6b0e8e
public loc_6b0ea0
public loc_6b0f0f
public loc_6b0f36
public loc_6b0f3b
public loc_6b0f74
public loc_6b0f7c
public loc_6b0fa8
public loc_6b0fdb
public loc_6b10aa
public loc_6b10b3
public loc_6b1117
public loc_6b11a3
public loc_6b11d5
public loc_6b12d6
public loc_6b12e3
.text segment byte public use32 'CODE'
_ZN11CAutomobileC2Eihh:
push -1
push offset _eh_handler_6b0a90
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0ACh
mov eax, dword ptr [esp + 0C0h]
push ebx
push esi
push edi
mov esi, ecx
push eax
mov dword ptr [esp + 028h], esi
call near ptr _ZN8CVehicleC2Eh
lea edi, [esi + 05A0h]
xor ebx, ebx
mov ecx, edi
mov dword ptr [esp + 0C0h], ebx
mov dword ptr [esi], offset _ZTV11CAutomobile
call near ptr _ZN14CDamageManager17ResetDamageStatusEv
mov dword ptr [edi], 03F000000h
xor eax, eax
lea edi, [esi + 05B8h]
mov ecx, 024h
rep stosd
lea eax, [esi + 06ACh]
mov ecx, 3
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6b0b00:
mov word ptr [eax], 0FFFFh
add eax, 020h
dec ecx
jne short loc_6b0b00
xor eax, eax
lea edi, [esi + 070Ch]
mov ecx, 6
rep stosd
mov eax, dword ptr [esp + 0C8h]
push ebp
mov ebp, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
movsx ecx, word ptr [ebp + 04Ah]
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esi + 0594h], ebx
mov dword ptr [esi + 0590h], ebx
mov dword ptr [esi + 08E4h], ebx
mov word ptr [esi + 086Ah], bx
cmp byte ptr ds:[taxiLightFlag], bl
mov cl, byte ptr [esi + 0868h]
je short loc_6b0b5d
or cl, 1
jmp short loc_6b0b60
loc_6b0b5d:
and cl, 0FEh
loc_6b0b60:
mov dl, cl
and dl, 1
mov byte ptr [esi + 0868h], cl
or dl, 030h
push eax
mov ecx, esi
mov byte ptr [esi + 0868h], dl
call near ptr _ZN8CVehicle13SetModelIndexEj
lea edx, [esi + 0648h]
xor eax, eax
mov edi, edx
mov ecx, 019h
rep stosd
mov eax, dword ptr [esi + 018h]
push edx
push eax
call near ptr _ZN15CClumpModelInfo14FillFrameArrayEP7RpClumpPP7RwFrame
movzx eax, byte ptr [esp + 024h]
imul eax, eax, 0E0h
lea eax, [eax + unk_c2b9dc]
mov dword ptr [esi + 0384h], eax
mov eax, dword ptr [eax + 0D0h]
add esp, 8
test eax, 010000h
mov dword ptr [esi + 038Ch], eax
je short loc_6b0bdc
call near ptr _rand
test al, 3
jne short loc_6b0bdc
movzx ecx, word ptr ds:[MI_HYDRAULICS]
push ecx
mov ecx, esi
call near ptr _ZN8CVehicle17AddVehicleUpgradeEi
loc_6b0bdc:
mov edx, dword ptr [esp + 01Ch]
push edx
mov ecx, offset mod_HandlingManager
call near ptr _ZN16cHandlingDataMgr16GetFlyingPointerEh
push 1
mov dword ptr [esi + 0388h], eax
mov eax, dword ptr ds:[unk_870fd4]
lea ecx, [esi + 0437h]
push ecx
lea edx, [esi + 0436h]
mov dword ptr [esi + 0804h], eax
push edx
lea eax, [esi + 0435h]
push eax
lea ecx, [esi + 0434h]
push ecx
mov ecx, ebp
mov dword ptr [esi + 0964h], ebx
mov dword ptr [esi + 0808h], ebx
mov dword ptr [esi + 080Ch], ebx
call near ptr _ZN17CVehicleModelInfo19ChooseVehicleColourERhS0_S0_S0_i
mov al, byte ptr [esi + 0429h]
and al, 0F0h
mov byte ptr [esi + 0429h], al
mov cl, al
mov eax, dword ptr [esi + 0384h]
test byte ptr [eax + 0CCh], 1
je short loc_6b0c5b
or cl, 1
mov byte ptr [esi + 0429h], cl
loc_6b0c5b:
mov dl, byte ptr [eax + 0CCh]
mov cl, 8
db 084h,0D1h ; test cl, dl
je short loc_6b0c6e
or byte ptr [esi + 0429h], 4
loc_6b0c6e:
test byte ptr [eax + 0CCh], 2
je short loc_6b0c7e
or byte ptr [esi + 0429h], 2
loc_6b0c7e:
test byte ptr [eax + 0CCh], 4
je short loc_6b0c8d
or byte ptr [esi + 0429h], cl
loc_6b0c8d:
test byte ptr [esi + 0429h], 2
mov edi, 014h
mov ebp, 0BFA0D97Ch
mov eax, 03FA0D97Ch
mov ecx, 0BFC90FDBh
mov byte ptr [esi + 05F2h], 2
mov dword ptr [esi + 05ECh], ebx
mov word ptr [esi + 05F0h], di
je short loc_6b0cd0
mov dword ptr [esi + 05E8h], ecx
mov dword ptr [esi + 0600h], 03FC90FDBh
jmp short loc_6b0cdc
loc_6b0cd0:
mov dword ptr [esi + 05E8h], ebp
mov dword ptr [esi + 0600h], eax
loc_6b0cdc:
mov dword ptr [esi + 0604h], ebx
mov byte ptr [esi + 060Ah], 2
mov word ptr [esi + 0608h], di
cmp word ptr [esi + 022h], 01B0h
jne short loc_6b0d50
mov eax, 03F800000h
mov dword ptr [esi + 0618h], eax
mov dword ptr [esi + 061Ch], eax
mov dword ptr [esi + 0624h], eax
mov dword ptr [esi + 0628h], eax
mov dword ptr [esi + 0630h], eax
mov dword ptr [esi + 0634h], eax
mov dword ptr [esi + 063Ch], eax
mov dword ptr [esi + 0640h], eax
mov edx, dword ptr [esi + 0660h]
push edx
call near ptr _Z14GetFirstObjectP7RwFrame
mov byte ptr [eax + 2], bl
mov eax, dword ptr [esi + 0654h]
push eax
call near ptr _Z14GetFirstObjectP7RwFrame
add esp, 8
mov byte ptr [eax + 2], bl
jmp short loc_6b0db1
loc_6b0d50:
test byte ptr [esi + 0429h], 1
mov byte ptr [esi + 0622h], 2
mov dword ptr [esi + 061Ch], ebx
je short loc_6b0d8a
mov dword ptr [esi + 0618h], ecx
mov word ptr [esi + 0620h], 010h
mov dword ptr [esi + 0630h], 03FC90FDBh
mov word ptr [esi + 0638h], 013h
jmp short loc_6b0da4
loc_6b0d8a:
mov dword ptr [esi + 0618h], ebp
mov word ptr [esi + 0620h], di
mov dword ptr [esi + 0630h], eax
mov word ptr [esi + 0638h], di
loc_6b0da4:
mov dword ptr [esi + 0634h], ebx
mov byte ptr [esi + 063Ah], 2
loc_6b0db1:
mov ecx, dword ptr [esi + 0384h]
test byte ptr [ecx + 0CCh], 010h
mov byte ptr [esi + 05C2h], bl
mov dword ptr [esi + 05BCh], ebx
je short loc_6b0de1
mov dword ptr [esi + 05B8h], 0BF71463Bh
mov word ptr [esi + 05C0h], 024h
jmp short loc_6b0df4
loc_6b0de1:
mov dword ptr [esi + 05B8h], 03F71463Bh
mov word ptr [esi + 05C0h], 021h
loc_6b0df4:
mov edx, dword ptr [esi + 0384h]
mov eax, dword ptr [edx + 0CCh]
test al, 020h
je short loc_6b0e15
mov dword ptr [esi + 05D0h], ebp
mov word ptr [esi + 05D8h], 015h
jmp short loc_6b0e3f
loc_6b0e15:
test al, 040h
je short loc_6b0e2e
mov dword ptr [esi + 05D0h], 03FC90FDBh
mov word ptr [esi + 05D8h], 012h
jmp short loc_6b0e3f
loc_6b0e2e:
mov dword ptr [esi + 05D0h], 0BF71463Bh
mov word ptr [esi + 05D8h], di
loc_6b0e3f:
mov dword ptr [esi + 05D4h], ebx
mov byte ptr [esi + 05DAh], bl
mov eax, dword ptr [esi + 0384h]
mov ecx, dword ptr [eax + 0CCh]
test ch, 1
je short loc_6b0e8e
push 4
lea edi, [esi + 05A0h]
push 2
mov ecx, edi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 3
mov ecx, edi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 4
mov ecx, edi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
push 4
push 5
mov ecx, edi
call near ptr _ZN14CDamageManager13SetDoorStatusE6eDoorsj
loc_6b0e8e:
lea edi, [esi + 08CCh]
mov ebp, 6
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_6b0ea0:
fld dword ptr ds:[unk_870fd8]
mov ecx, dword ptr ds:[unk_870fd8]
fchs
mov dword ptr [esp + 024h], ecx
fstp dword ptr [esp + 01Ch]
call near ptr _rand
mov dword ptr [esp + 020h], eax
fild dword ptr [esp + 020h]
add edi, 4
dec ebp
fmul dword ptr ds:[unk_858c7c]
fld dword ptr [esp + 024h]
fsub dword ptr [esp + 01Ch]
fmul st(0), st(1)
fadd dword ptr [esp + 01Ch]
fstp dword ptr [edi - 4]
fstp st(0)
jne short loc_6b0ea0
mov ax, word ptr [esi + 022h]
cmp ax, 020Dh
jne short loc_6b0f0f
cmp dword ptr [esi + 069Ch], ebx
je short loc_6b0f0f
cmp word ptr [esi + 06ACh], -1
lea ecx, [esi + 06ACh]
jne short loc_6b0f3b
push 03F800000h
push 2
push 015h
jmp short loc_6b0f36
loc_6b0f0f:
cmp ax, 0213h
jne short loc_6b0f3b
cmp dword ptr [esi + 068Ch], ebx
je short loc_6b0f3b
cmp word ptr [esi + 06ACh], -1
lea ecx, [esi + 06ACh]
jne short loc_6b0f3b
push 03F800000h
push 1
push 011h
loc_6b0f36:
call near ptr _ZN14CBouncingPanel8SetPanelEssf
loc_6b0f3b:
test dword ptr [esi + 038Ch], 010000000h
je short loc_6b0fa8
mov ax, word ptr [esi + 022h]
fld dword ptr ds:[unk_858b38]
cmp ax, 0256h
mov byte ptr [esi + 0717h], 1
je short loc_6b0f74
cmp ax, 01A3h
je short loc_6b0f74
cmp ax, 0199h
jne short loc_6b0f7c
fstp st(0)
fld dword ptr ds:[unk_858c58]
jmp short loc_6b0f7c
loc_6b0f74:
fstp st(0)
fld dword ptr ds:[unk_858b10]
loc_6b0f7c:
fld dword ptr ds:[_Pi]
mov byte ptr [esi + 0716h], 2
fmul st(0), st(1)
mov word ptr [esi + 0714h], 0C4h
fstp dword ptr [esi + 070Ch]
fmul dword ptr ds:[_minusPi]
fstp dword ptr [esi + 0710h]
jmp short loc_6b0fdb
loc_6b0fa8:
cmp word ptr [esi + 022h], 0220h
jne short loc_6b0fdb
mov dword ptr [esi + 070Ch], 03EA0D97Ch
mov dword ptr [esi + 0710h], 0BEA0D97Ch
mov byte ptr [esi + 0716h], 2
mov word ptr [esi + 0714h], 0184h
mov byte ptr [esi + 0717h], 1
loc_6b0fdb:
mov dword ptr [esp + 010h], 0
mov eax, dword ptr [esp + 010h]
lea edx, [esi + 08B4h]
mov dword ptr [edx], eax
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
mov dword ptr [edx + 4], ecx
mov dword ptr [esp + 018h], 0
mov eax, dword ptr [esp + 018h]
mov dword ptr [edx + 8], eax
mov dword ptr [esp + 010h], 0
mov edx, dword ptr [esp + 010h]
lea ecx, [esi + 08C0h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], eax
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
mov ecx, dword ptr [esi + 0384h]
mov eax, dword ptr [ecx + 4]
mov dword ptr [esi + 08Ch], eax
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [esi + 090h], edx
lea eax, [ecx + 014h]
mov edi, dword ptr [eax]
lea edx, [esi + 0A4h]
mov dword ptr [edx], edi
mov edi, dword ptr [eax + 4]
mov dword ptr [edx + 4], edi
mov eax, dword ptr [eax + 8]
mov dword ptr [edx + 8], eax
mov dword ptr [esi + 09Ch], 03D4CCCCDh
mov edx, dword ptr [ecx + 024h]
mov dword ptr [esi + 0A0h], edx
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 041h
jne short loc_6b10aa
fld dword ptr [ecx + 010h]
fdiv dword ptr ds:[unk_870fcc]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esi + 098h]
jmp short loc_6b10b3
loc_6b10aa:
mov eax, dword ptr [ecx + 010h]
mov dword ptr [esi + 098h], eax
loc_6b10b3:
xor ecx, ecx
mov dword ptr [esi + 08ACh], ebx
mov dword ptr [esi + 08A8h], ebx
mov dword ptr [esi + 0870h], ebx
mov dword ptr [esi + 0874h], ebx
mov dword ptr [esi + 0494h], ebx
mov dword ptr [esi + 049Ch], ebx
mov dword ptr [esi + 04A0h], ebx
mov dword ptr [esi + 0928h], ebx
mov dword ptr [esi + 0964h], ebx
mov dword ptr [esi + 08B0h], ebx
mov word ptr [esi + 086Ch], bx
mov word ptr [esi + 086Eh], bx
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], ecx
lea eax, [esi + 07D4h]
lea edx, [esi + 08F8h]
loc_6b1117:
mov ebp, dword ptr [esp + 010h]
mov edi, edx
mov dword ptr [edi], ebp
mov ebp, dword ptr [esp + 014h]
mov dword ptr [edi + 4], ebp
mov ebp, dword ptr [esp + 018h]
mov dword ptr [edi + 8], ebp
mov edi, 03F800000h
mov dword ptr [eax + 0114h], ebx
mov dword ptr [eax], edi
mov dword ptr [eax + 010h], edi
mov dword ptr [eax + 020h], ebx
mov dword ptr [eax + 054h], ebx
mov dword ptr [eax + 074h], ebx
mov dword ptr [eax + 084h], ebx
mov dword ptr [eax + 0194h], ebx
mov dword ptr [eax + 03Ch], ebx
mov byte ptr [esi + ecx*1 + 0820h], bl
inc ecx
add eax, 4
add edx, 0Ch
cmp ecx, 4
jl short loc_6b1117
cmp byte ptr [esp + 0D4h], bl
mov byte ptr [esi + 0960h], bl
mov byte ptr [esi + 0961h], bl
mov byte ptr [esi + 0962h], bl
mov dword ptr [esi + 0898h], ebx
mov dword ptr [esi + 089Ch], ebx
mov dword ptr [esi + 08A0h], edi
mov dword ptr [esi + 08A4h], edi
pop ebp
je short loc_6b11a3
mov ecx, esi
call near ptr _ZN11CAutomobile20SetupSuspensionLinesEv
loc_6b11a3:
mov cl, byte ptr [esi + 036h]
mov eax, dword ptr [esi + 04F8h]
and cl, 7
or cl, 010h
cmp eax, 1
mov byte ptr [esi + 036h], cl
mov byte ptr [esi + 0484h], bl
jne short loc_6b11d5
mov ecx, esi
call near ptr _ZNK8CVehicle23IsLawEnforcementVehicleEv
test al, al
je short loc_6b11d5
mov dword ptr [esi + 04F8h], 5
loc_6b11d5:
mov ax, word ptr [esi + 022h]
db 066h,03Dh,0FEh,0FFh ; cmp ax, 0xfffe
mov dword ptr [esi + 094Ch], ebx
mov dword ptr [esi + 0950h], 03D4CCCCDh
mov dword ptr [esi + 0958h], ebx
mov dword ptr [esi + 0954h], 0BF800000h
mov byte ptr [esi + 0980h], bl
mov dword ptr [esi + 0948h], ebx
mov dword ptr [esi + 0944h], ebx
jne near ptr loc_6b12d6
mov edx, dword ptr [esi + 065Ch]
push edx
call near ptr _Z14GetFirstObjectP7RwFrame
add esp, 4
mov byte ptr [eax + 2], bl
cmp word ptr [esi + 022h], -2
jne near ptr loc_6b12e3
mov dword ptr [esp + 0B0h], ebx
mov dword ptr [esp + 0B4h], ebx
mov eax, dword ptr [esi + 0650h]
push ebx
add eax, 010h
push eax
lea ecx, [esp + 078h]
mov byte ptr [esp + 0C8h], 1
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov ecx, dword ptr [esi + 065Ch]
add ecx, 010h
push ebx
push ecx
lea ecx, [esp + 030h]
call near ptr _ZN7CMatrixC2EP11RwMatrixTagb
fld dword ptr [esp + 058h]
mov eax, dword ptr [esp + 05Ch]
fadd dword ptr ds:[unk_858b1c]
mov edx, dword ptr [esp + 058h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esp + 060h]
push eax
mov dword ptr [esp + 010h], edx
fstp dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 010h]
push ebx
push ecx
lea ecx, [esp + 07Ch]
mov byte ptr [esp + 0CCh], 2
call near ptr _ZN7CMatrix12SetTranslateEfff
lea ecx, [esp + 070h]
call near ptr _ZNK7CMatrix8UpdateRWEv
lea ecx, [esp + 028h]
mov byte ptr [esp + 0C0h], 1
call near ptr _ZN7CMatrixD2Ev
lea ecx, [esp + 070h]
mov byte ptr [esp + 0C0h], bl
call near ptr _ZN7CMatrixD2Ev
jmp short loc_6b12e3
loc_6b12d6:
cmp ax, 01B0h
jne short loc_6b12e3
or dword ptr [esi + 040h], offset _eh_unwind_629080_8+96
loc_6b12e3:
push esi
lea ecx, [esi + 0138h]
mov dword ptr [esi + 0978h], ebx
mov dword ptr [esi + 097Ch], ebx
call near ptr _ZN21CAEVehicleAudioEntity10InitialiseEP7CEntity
mov ecx, dword ptr [esp + 0B8h]
mov dword ptr [esi + 0984h], ebx
mov byte ptr [esi + 0981h], bl
pop edi
mov eax, esi
pop esi
pop ebx
mov dword ptr fs:[0], ecx
add esp, 0B8h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
