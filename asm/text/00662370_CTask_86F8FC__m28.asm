.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskComplexHandsignalAnim@@QAE@II@Z:near
extern CTask_86FB18__constructor:near
extern _CEvent_86F8B8__constructor:near
extern _CEvent_86F8B8__destructor:near
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10FxSystem_c11PlayAndKillEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN21CPedGroupIntelligence27SetDefaultTaskAllocatorTypeEi:near
extern _ZN21CTaskSimpleStandStillC2Eibbf:near
extern _ZN4CPed29GetEntityThatThisPedIsHoldingEv:near
extern _ZN4CPed3SayEtjfhhh:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity9IsVisibleEv:near
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _ZNK19CPedGroupMembership9GetMemberEi:near
extern __ftol2:near
extern _eh_handler_662370:near
extern _miCjBearBottle:byte
extern _miCjCiggy:byte
extern _rand:near
extern aExhale:byte
extern aGangs:byte
extern aTaskgangleader:byte
extern dummy_691720:near
extern g_fxMan:byte
extern g_ikChainMan:byte
extern random:near
extern sub_4aa400:near
extern sub_5e0460:near
extern sub_65e730:near
extern sub_65e7f0:near
extern sub_65ea50:near
extern sub_669ff0:near
extern unk_858628:byte
extern unk_858b14:byte
extern unk_858b8c:byte
extern unk_858ca0:byte
extern unk_859000:byte
public CTask_86F8FC__m28
public loc_6623db
public loc_6623ea
public loc_662407
public loc_66240a
public loc_66244b
public loc_6624ba
public loc_6624c1
public loc_6624e8
public loc_662557
public loc_66255b
public loc_66261a
public loc_6626a4
public loc_6626c3
public loc_6626e9
public loc_6626fd
public loc_662718
public loc_66273c
public loc_662759
public loc_662760
public loc_66281b
public loc_662838
public loc_66283f
public loc_66288d
public loc_66288f
public loc_6628a7
public loc_6628f6
public loc_66298c
public loc_6629bb
public loc_6629bd
public loc_6629d6
public loc_6629d9
.text segment byte public use32 'CODE'
CTask_86F8FC__m28:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_662370
push eax
mov dword ptr fs:[0], esp
sub esp, 028h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 044h]
mov ebp, ecx
and dword ptr [esi + 0474h], 0FFBFFFFFh
mov al, byte ptr [ebp + 034h]
test al, al
push edi
jne short loc_6623ea
call near ptr sub_65e7f0
test al, al
je short loc_66240a
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ecx, eax
shl ecx, 5
add ecx, offset _ZN12CAnimManager14ms_aAnimBlocksE
mov dl, byte ptr [ecx + 010h]
add esp, 4
cmp dl, 1
je short loc_6623db
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
jmp short loc_662407
loc_6623db:
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [ebp + 034h], 1
jmp short loc_66240a
loc_6623ea:
call near ptr sub_65e7f0
test al, al
jne short loc_66240a
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
mov byte ptr [ebp + 034h], 0
loc_662407:
add esp, 8
loc_66240a:
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx]
call dword ptr [eax + 010h]
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0390h
jne near ptr loc_6624c1
mov al, byte ptr [ebp + 018h]
test al, al
je near ptr loc_6624c1
test al, al
je near ptr loc_6624c1
mov al, byte ptr [ebp + 019h]
test al, al
je short loc_66244b
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebp + 010h], eax
mov byte ptr [ebp + 019h], 0
loc_66244b:
mov ecx, dword ptr [ebp + 014h]
mov ebx, dword ptr [ebp + 010h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, ebx
cmp edi, ecx
sbb al, al
inc al
test al, al
je short loc_6624c1
mov ecx, dword ptr [ebp + 8]
push esi
call near ptr sub_669ff0
fcomp dword ptr ds:[unk_858ca0]
fnstsw ax
test ah, 5
jp short loc_6624c1
mov ecx, dword ptr [ebp + 0Ch]
push 5
add ecx, 030h
call near ptr _ZN21CPedGroupIntelligence27SetDefaultTaskAllocatorTypeEi
push 020h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 048h], eax
test eax, eax
mov dword ptr [esp + 040h], 1
je short loc_6624ba
push 041000000h
push 0
push 0
push 01F4h
mov ecx, eax
call near ptr _ZN21CTaskSimpleStandStillC2Eibbf
jmp near ptr loc_6629d9
loc_6624ba:
xor eax, eax
jmp near ptr loc_6629d9
loc_6624c1:
mov al, byte ptr [ebp + 030h]
test al, al
je near ptr loc_66255b
test al, al
je near ptr loc_66255b
mov al, byte ptr [ebp + 031h]
test al, al
je short loc_6624e8
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebp + 028h], edx
mov byte ptr [ebp + 031h], 0
loc_6624e8:
mov eax, dword ptr [ebp + 02Ch]
mov ebx, dword ptr [ebp + 028h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add eax, ebx
cmp edi, eax
sbb al, al
inc al
test al, al
je short loc_66255b
mov eax, dword ptr [esi + 018h]
test eax, eax
mov dword ptr [esp + 018h], 0
mov dword ptr [esp + 01Ch], 03DCCCCCDh
mov dword ptr [esp + 020h], 0
je short loc_66255b
mov eax, dword ptr [eax + 4]
add eax, 010h
test eax, eax
je short loc_66255b
push 0
push eax
lea ecx, [esp + 020h]
push ecx
push offset aExhale
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c14CreateFxSystemEPcP5RwV3dP11RwMatrixTagh
mov edi, eax
test edi, edi
je short loc_662557
push 5
push esi
mov ecx, edi
call near ptr sub_4aa400
mov ecx, edi
call near ptr _ZN10FxSystem_c11PlayAndKillEv
loc_662557:
mov byte ptr [ebp + 030h], 0
loc_66255b:
mov edx, dword ptr [ebp]
push esi
mov ecx, ebp
call dword ptr [edx + 02Ch]
mov ecx, esi
call near ptr _ZN7CEntity9IsVisibleEv
test al, al
je near ptr loc_6629d6
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
jne near ptr loc_66261a
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 048h], eax
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_858628]
call near ptr __ftol2
cmp eax, 05Fh
jle short loc_66261a
push 01388h
push 0BB8h
call near ptr random
mov dword ptr [esp + 050h], eax
fild dword ptr [esp + 050h]
push 8
push 0
fstp dword ptr [esp + 058h]
call near ptr random
mov ecx, dword ptr [ebp + 0Ch]
add esp, 010h
push eax
add ecx, 8
call near ptr _ZNK19CPedGroupMembership9GetMemberEi
mov edi, eax
test edi, edi
je short loc_66261a
cmp edi, esi
je short loc_66261a
fld dword ptr [esp + 048h]
push 0
push 3
push 01F4h
push 03E19999Ah
push 1
push 0
push 5
call near ptr __ftol2
push eax
push edi
push esi
push offset aTaskgangleader
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_66261a:
mov al, byte ptr [ebp + 034h]
test al, al
je near ptr loc_6629d6
cmp dword ptr [esi + 0534h], 6
jge near ptr loc_6629d6
mov ecx, esi
call near ptr _ZN4CPed29GetEntityThatThisPedIsHoldingEv
test eax, eax
mov dword ptr [esp + 048h], eax
je near ptr loc_6628f6
mov eax, dword ptr [esi + 018h]
push 012Bh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ecx, dword ptr [esi + 018h]
push 012Ch
push ecx
mov dword ptr [esp + 020h], eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov edx, dword ptr [esi + 018h]
push 012Dh
push edx
mov edi, eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov dword ptr [esp + 02Ch], eax
mov eax, dword ptr [esi + 018h]
push 012Eh
push eax
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
mov ebx, eax
mov eax, dword ptr [esp + 030h]
add esp, 020h
test eax, eax
jne short loc_6626a4
test edi, edi
jne short loc_6626a4
mov eax, dword ptr [esp + 014h]
test eax, eax
jne short loc_6626a4
test ebx, ebx
je short loc_662718
loc_6626a4:
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_6626c3
push 0FAh
push esi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_6626c3:
mov ecx, dword ptr [esi + 0474h]
or ecx, 0400000h
test edi, edi
mov dword ptr [esi + 0474h], ecx
je short loc_6626e9
fld dword ptr [edi + 020h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jnp short loc_6626fd
loc_6626e9:
test ebx, ebx
je short loc_662718
fld dword ptr [ebx + 020h]
fcomp dword ptr ds:[unk_858b8c]
fnstsw ax
test ah, 5
jp short loc_662718
loc_6626fd:
mov al, byte ptr [ebp + 030h]
test al, al
jne short loc_662718
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ebp + 028h], ecx
mov dword ptr [ebp + 02Ch], 0A8Ch
mov byte ptr [ebp + 030h], 1
loc_662718:
mov edx, dword ptr [esp + 048h]
movsx eax, word ptr [edx + 022h]
movzx ecx, word ptr ds:[_miCjBearBottle]
cmp eax, ecx
jne short loc_66273c
push 0
push 0
push 0
push 03E4CCCCDh
push 0
push 017h
jmp short loc_662759
loc_66273c:
movzx edx, word ptr ds:[_miCjCiggy]
cmp eax, edx
jne short loc_662760
push 0
push 0
push 0
push 03E4CCCCDh
push 0
push 0C8h
loc_662759:
mov ecx, esi
call near ptr _ZN4CPed3SayEtjfhhh
loc_662760:
mov eax, dword ptr [esi + 047Ch]
push 04BBh
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
jne near ptr loc_6629d6
push 01F4h
push eax
call near ptr random
add esp, 8
cmp eax, 0C8h
jne near ptr loc_6628a7
mov eax, dword ptr [esp + 010h]
test eax, eax
jne near ptr loc_6629d6
test edi, edi
jne near ptr loc_6629d6
mov eax, dword ptr [esp + 014h]
test eax, eax
jne near ptr loc_6629d6
test ebx, ebx
jne near ptr loc_6629d6
mov eax, dword ptr [ebp + 0Ch]
push eax
push esi
call near ptr sub_65ea50
mov edi, eax
add esp, 8
test edi, edi
je near ptr loc_6629d6
mov ecx, edi
call near ptr _ZN4CPed29GetEntityThatThisPedIsHoldingEv
test eax, eax
jne near ptr loc_6629d6
movsx ecx, byte ptr [edi + 0718h]
imul ecx, ecx, 01Ch
mov eax, dword ptr [ecx + edi*1 + 05A0h]
test eax, eax
jne near ptr loc_6629d6
mov edx, dword ptr [esp + 048h]
movsx eax, word ptr [edx + 022h]
movzx ecx, word ptr ds:[_miCjBearBottle]
cmp eax, ecx
jne short loc_66281b
push ebx
push ebx
push ebx
push 03F800000h
push ebx
push 018h
jmp short loc_662838
loc_66281b:
movzx edx, word ptr ds:[_miCjCiggy]
cmp eax, edx
jne short loc_66283f
push 0
push 0
push 0
push 03F800000h
push 0
push 0C9h
loc_662838:
mov ecx, edi
call near ptr _ZN4CPed3SayEtjfhhh
loc_66283f:
push 0
push esi
lea ecx, [esp + 02Ch]
call near ptr _CEvent_86F8B8__constructor
mov eax, dword ptr [edi + 047Ch]
push 0
lea ecx, [esp + 028h]
push ecx
lea ecx, [eax + 068h]
mov dword ptr [esp + 048h], 2
call near ptr _ZN11CEventGroup3AddER6CEventb
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 048h], eax
test eax, eax
mov byte ptr [esp + 040h], 3
je short loc_66288d
push 1
push edi
mov ecx, eax
call near ptr CTask_86FB18__constructor
mov esi, eax
jmp short loc_66288f
loc_66288d:
xor esi, esi
loc_66288f:
lea ecx, [esp + 024h]
mov dword ptr [esp + 040h], 0FFFFFFFFh
call near ptr _CEvent_86F8B8__destructor
mov eax, esi
jmp near ptr loc_6629d9
loc_6628a7:
push 064h
push 0
call near ptr random
add esp, 8
cmp eax, 032h
jne near ptr loc_6629d6
mov eax, dword ptr [esi + 047Ch]
push 0133h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
mov edi, eax
test edi, edi
je near ptr loc_6629d6
mov edx, dword ptr [esp + 048h]
push 034h
push edx
push esi
call near ptr sub_65e730
add esp, 8
push eax
mov ecx, edi
call near ptr dummy_691720
jmp near ptr loc_6629d6
loc_6628f6:
mov ecx, esi
call near ptr sub_5e0460
test al, al
jne near ptr loc_6629d6
mov eax, dword ptr [esi + 047Ch]
push 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne near ptr loc_6629d6
push 01F4h
push eax
call near ptr random
add esp, 8
cmp eax, 032h
jle short loc_66298c
cmp eax, 038h
jge short loc_66298c
push 020h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 014h], edi
test edi, edi
mov dword ptr [esp + 040h], 4
je short loc_6629bb
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 048h], eax
fild dword ptr [esp + 048h]
fmul dword ptr ds:[unk_858b14]
fmul dword ptr ds:[unk_859000]
call near ptr __ftol2
push 0
push 040800000h
add eax, 0117h
push eax
push 034h
mov ecx, edi
call near ptr _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb
jmp short loc_6629bd
loc_66298c:
cmp eax, 064h
jne short loc_6629d6
push 018h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 048h], eax
test eax, eax
mov dword ptr [esp + 040h], 5
je short loc_6629bb
push 040800000h
push -1
mov ecx, eax
call near ptr ??0CTaskComplexHandsignalAnim@@QAE@II@Z
jmp short loc_6629bd
loc_6629bb:
xor eax, eax
loc_6629bd:
mov ecx, dword ptr [esi + 047Ch]
push 4
add ecx, 4
push eax
mov dword ptr [esp + 048h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_6629d6:
mov eax, dword ptr [ebp + 8]
loc_6629d9:
mov ecx, dword ptr [esp + 038h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 034h
ret 4
db 090h,090h
.text ends
end
