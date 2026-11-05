.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__Sub:near
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN18CTaskSimpleRunAnimC2E12AssocGroupId11AnimationIdfb:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CTaskManager16GetTaskSecondaryEi:near
extern _ZNK19CPedGroupMembership9GetLeaderEv:near
extern __ftol2:near
extern _eh_handler_6605c0:near
extern _rand:near
extern aGangs:byte
extern aTaskstareatped:byte
extern g_ikChainMan:byte
extern random:near
extern sub_6181d0:near
extern sub_65e7f0:near
extern sub_65e860:near
extern unk_858b14:byte
extern unk_858b40:byte
extern unk_859000:byte
extern unk_859a44:byte
public CTask_86FA2C__m28
public loc_6605fd
public loc_660617
public loc_660656
public loc_660665
public loc_660682
public loc_660685
public loc_6606e0
public loc_660717
public loc_660760
public loc_66076f
public loc_660772
public loc_66082a
public loc_66082c
public loc_660845
public loc_66084a
public loc_660869
public loc_66086b
.text segment byte public use32 'CODE'
CTask_86FA2C__m28:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_6605c0
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
push ebx
push ebp
push esi
mov esi, ecx
mov al, byte ptr [esi + 020h]
xor bl, bl
test al, al
push edi
je short loc_660617
test al, al
je short loc_660617
mov al, byte ptr [esi + 021h]
test al, al
je short loc_6605fd
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 018h], eax
mov byte ptr [esi + 021h], bl
loc_6605fd:
mov ecx, dword ptr [esi + 01Ch]
mov ebp, dword ptr [esi + 018h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, ebp
cmp edi, ecx
sbb al, al
inc al
test al, al
je short loc_660617
mov bl, 1
loc_660617:
mov al, byte ptr [esi + 025h]
test al, al
jne short loc_660665
call near ptr sub_65e7f0
test al, al
je short loc_660685
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ecx, eax
shl ecx, 5
add ecx, offset _ZN12CAnimManager14ms_aAnimBlocksE
mov dl, byte ptr [ecx + 010h]
add esp, 4
cmp dl, 1
je short loc_660656
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
jmp short loc_660682
loc_660656:
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 025h], 1
jmp short loc_660685
loc_660665:
call near ptr sub_65e7f0
test al, al
jne short loc_660685
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
mov byte ptr [esi + 025h], 0
loc_660682:
add esp, 8
loc_660685:
mov eax, dword ptr [esi + 010h]
test eax, eax
mov ebp, dword ptr [esp + 030h]
je near ptr loc_66084a
test bl, bl
jne near ptr loc_66084a
push eax
push ebp
call near ptr sub_65e860
mov al, byte ptr [esi + 024h]
add esp, 8
test al, al
mov ecx, offset g_ikChainMan
jne short loc_6606e0
mov edx, dword ptr [esi + 010h]
push 0
push 3
push 01F4h
push 03E19999Ah
push 1
push 0
push 5
push 098967Fh
push edx
push ebp
push offset aTaskstareatped
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
mov byte ptr [esi + 024h], 1
jmp short loc_660717
loc_6606e0:
mov edi, dword ptr [esi + 010h]
push ebp
call near ptr sub_6181d0
cmp eax, edi
je short loc_660717
push 0
push 3
push 01F4h
push 03E19999Ah
push 1
push 0
push 5
push 098967Fh
push edi
push ebp
push offset aTaskstareatped
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c6LookAtEPcP4CPedP7CEntityiiP5RwV3dhfiih
loc_660717:
mov al, byte ptr [esi + 025h]
test al, al
je near ptr loc_66084a
mov eax, dword ptr [esi + 010h]
test eax, eax
je near ptr loc_66084a
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_66084a
lea ecx, [eax + 8]
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
test eax, eax
je near ptr loc_66084a
mov ecx, dword ptr [esi + 0Ch]
add ecx, 8
call near ptr _ZNK19CPedGroupMembership9GetLeaderEv
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_660760
lea edx, [eax + 4]
loc_660760:
mov eax, dword ptr [esi + 010h]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66076f
lea eax, [ecx + 030h]
jmp short loc_660772
loc_66076f:
add eax, 4
loc_660772:
push edx
push eax
lea eax, [esp + 01Ch]
push eax
call near ptr CVector__Sub
add esp, 0Ch
lea ecx, [esp + 014h]
call near ptr CVector__MagnitudeSqr
fcomp dword ptr ds:[unk_859a44]
fnstsw ax
test ah, 041h
jp near ptr loc_66084a
mov eax, dword ptr [ebp + 047Ch]
push 4
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager16GetTaskSecondaryEi
test eax, eax
jne near ptr loc_660845
push 064h
push eax
call near ptr random
mov dword ptr [esp + 038h], eax
fild dword ptr [esp + 038h]
add esp, 8
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 044h
jp short loc_660845
push 020h
call near ptr _ZN5CTasknwEj
mov edi, eax
add esp, 4
mov dword ptr [esp + 010h], edi
test edi, edi
mov dword ptr [esp + 028h], 0
je short loc_66082a
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 030h], eax
fild dword ptr [esp + 030h]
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
jmp short loc_66082c
loc_66082a:
xor eax, eax
loc_66082c:
mov ecx, dword ptr [ebp + 047Ch]
push 4
push eax
add ecx, 4
mov dword ptr [esp + 030h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_660845:
mov eax, dword ptr [esi + 8]
jmp short loc_66086b
loc_66084a:
push ebp
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_660869
push 01F4h
push ebp
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_660869:
xor eax, eax
loc_66086b:
mov ecx, dword ptr [esp + 020h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 01Ch
ret 4
.text ends
end
