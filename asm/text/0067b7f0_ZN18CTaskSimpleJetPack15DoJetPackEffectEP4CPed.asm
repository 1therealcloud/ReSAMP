.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _ZN10FxSystem_c12SetConstTimeEhf:near
extern _ZN10FxSystem_c12SetOffsetPosEP5RwV3d:near
extern _ZN10FxSystem_c16CopyParentMatrixEv:near
extern _ZN10FxSystem_c17SetLocalParticlesEh:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc:near
extern aJetball1:byte
extern aJetball2:byte
extern aJetpack:byte
extern fOne:byte
extern fZero:byte
extern g_fxMan:byte
extern unk_858b1c:byte
extern unk_c195d8:byte
extern unk_c195dc:byte
extern unk_c195e0:byte
extern unk_c195e4:byte
public _ZN18CTaskSimpleJetPack15DoJetPackEffectEP4CPed
public loc_67b871
public loc_67b8ce
public loc_67b8cf
public loc_67b8fd
public loc_67b931
public loc_67b965
public loc_67b980
public loc_67b982
public loc_67b9bb
public loc_67b9e5
public loc_67b9f7
public loc_67ba09
.text segment byte public use32 'CODE'
_ZN18CTaskSimpleJetPack15DoJetPackEffectEP4CPed:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 018h]
sub esp, 0Ch
test eax, eax
push esi
mov esi, ecx
je near ptr loc_67b8cf
push edi
mov edi, dword ptr [eax + 4]
add edi, 010h
test edi, edi
je near ptr loc_67b8ce
mov eax, dword ptr [esi + 064h]
test eax, eax
jne short loc_67b871
push 0
push edi
lea ecx, [esp + 010h]
push ecx
push offset aJetpack
mov ecx, offset g_fxMan
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
mov dword ptr [esi + 064h], eax
je short loc_67b871
mov ecx, eax
call near ptr _ZN10FxSystem_c4PlayEv
mov ecx, dword ptr [esi + 064h]
push 1
call near ptr _ZN10FxSystem_c17SetLocalParticlesEh
mov ecx, dword ptr [esi + 064h]
call near ptr _ZN10FxSystem_c16CopyParentMatrixEv
mov dword ptr [esi + 06Ch], 0
loc_67b871:
mov eax, dword ptr [esi + 068h]
test eax, eax
jne short loc_67b8ce
push 0
push edi
lea edx, [esp + 010h]
push edx
push offset aJetpack
mov ecx, offset g_fxMan
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 0
mov dword ptr [esp + 020h], 0
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
test eax, eax
mov dword ptr [esi + 068h], eax
je short loc_67b8ce
mov ecx, eax
call near ptr _ZN10FxSystem_c4PlayEv
mov ecx, dword ptr [esi + 068h]
push 1
call near ptr _ZN10FxSystem_c17SetLocalParticlesEh
mov ecx, dword ptr [esi + 068h]
call near ptr _ZN10FxSystem_c16CopyParentMatrixEv
mov dword ptr [esi + 06Ch], 0
loc_67b8ce:
pop edi
loc_67b8cf:
test byte ptr ds:[unk_c195e4], 1
jne short loc_67b8fd
or dword ptr ds:[unk_c195e4], 1
mov dword ptr ds:[unk_c195d8], 0
mov dword ptr ds:[unk_c195dc], 0
mov dword ptr ds:[unk_c195e0], 0BE19999Ah
loc_67b8fd:
mov eax, dword ptr [esi + 064h]
test eax, eax
je short loc_67b931
mov eax, dword ptr [esi + 040h]
push offset aJetball1
push eax
call near ptr _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr [esi + 064h]
add esp, 0Ch
push eax
call near ptr _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag
mov ecx, dword ptr [esi + 064h]
push offset unk_c195d8
call near ptr _ZN10FxSystem_c12SetOffsetPosEP5RwV3d
loc_67b931:
mov eax, dword ptr [esi + 068h]
test eax, eax
je short loc_67b965
mov ecx, dword ptr [esi + 040h]
push offset aJetball2
push ecx
call near ptr _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
mov ecx, dword ptr [esi + 068h]
add esp, 0Ch
push eax
call near ptr _ZN10FxSystem_c9SetMatrixEP11RwMatrixTag
mov ecx, dword ptr [esi + 068h]
push offset unk_c195d8
call near ptr _ZN10FxSystem_c12SetOffsetPosEP5RwV3d
loc_67b965:
mov al, byte ptr [esi + 0Eh]
test al, al
jne short loc_67b980
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_67b980
xor al, al
jmp short loc_67b982
loc_67b980:
mov al, 1
loc_67b982:
movsx edx, al
mov dword ptr [esp + 014h], edx
fild dword ptr [esp + 014h]
fcom dword ptr [esi + 06Ch]
fnstsw ax
test ah, 041h
jne short loc_67b9bb
fstp st(0)
fld dword ptr [esi + 06Ch]
fadd dword ptr ds:[unk_858b1c]
fst dword ptr [esi + 06Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_67b9e5
mov dword ptr [esi + 06Ch], 03F800000h
jmp short loc_67b9e5
loc_67b9bb:
fcomp dword ptr [esi + 06Ch]
fnstsw ax
test ah, 5
jp short loc_67b9e5
fld dword ptr [esi + 06Ch]
fsub dword ptr ds:[unk_858b1c]
fst dword ptr [esi + 06Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_67b9e5
mov dword ptr [esi + 06Ch], 0
loc_67b9e5:
mov ecx, dword ptr [esi + 064h]
test ecx, ecx
je short loc_67b9f7
mov eax, dword ptr [esi + 06Ch]
push eax
push 1
call near ptr _ZN10FxSystem_c12SetConstTimeEhf
loc_67b9f7:
mov ecx, dword ptr [esi + 068h]
test ecx, ecx
je short loc_67ba09
mov edx, dword ptr [esi + 06Ch]
push edx
push 1
call near ptr _ZN10FxSystem_c12SetConstTimeEhf
loc_67ba09:
pop esi
add esp, 0Ch
ret 4
.text ends
end
