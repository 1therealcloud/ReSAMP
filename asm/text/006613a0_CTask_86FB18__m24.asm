.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c13AbortPointArmEiP4CPedi:near
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff:near
extern _ZN4CPed29GetEntityThatThisPedIsHoldingEv:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_6613a0:near
extern g_ikChainMan:byte
extern unk_858b8c:byte
extern unk_86e104:byte
extern unk_86fc7c:byte
extern unk_86fc80:byte
public CTask_86FB18__m24
public loc_6613fa
public loc_6613fc
public loc_66140f
public loc_66141d
public loc_66142c
public loc_66142f
public loc_6614b0
public loc_6614b3
public loc_66152c
public loc_66152e
public loc_661551
.text segment byte public use32 'CODE'
CTask_86FB18__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6613a0
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebx
mov ebx, dword ptr [esp + 020h]
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_66152e
mov ecx, ebx
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_66152e
mov ecx, dword ptr [esi + 0Ch]
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_66152e
mov al, byte ptr [esi + 010h]
test al, al
push edi
lea edi, [esi + 02Ch]
jne short loc_6613fa
mov ecx, dword ptr [esi + 0Ch]
jmp short loc_6613fc
loc_6613fa:
mov ecx, ebx
loc_6613fc:
call near ptr _ZN4CPed29GetEntityThatThisPedIsHoldingEv
mov ecx, eax
test ecx, ecx
mov dword ptr [edi], eax
je short loc_66140f
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_66140f:
mov eax, dword ptr [ebx + 014h]
test eax, eax
pop edi
lea edx, [eax + 030h]
jne short loc_66141d
lea edx, [ebx + 4]
loc_66141d:
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_66142c
lea eax, [ecx + 030h]
jmp short loc_66142f
loc_66142c:
add eax, 4
loc_66142f:
fld dword ptr [eax + 8]
fsub dword ptr [edx + 8]
fld dword ptr [eax + 4]
fsub dword ptr [edx + 4]
fstp dword ptr [esp + 024h]
fld dword ptr [eax]
fsub dword ptr [edx]
fst dword ptr [esp + 8]
fmul dword ptr [esp + 8]
fld dword ptr [esp + 024h]
fmul dword ptr [esp + 024h]
faddp st(1), st(0)
fld st(1)
fmul st(0), st(2)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_86e104]
fnstsw ax
test ah, 041h
jp near ptr loc_66152c
fmul dword ptr ds:[unk_858b8c]
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fld dword ptr [esp + 024h]
mov dword ptr [esi + 020h], eax
fmul dword ptr ds:[unk_858b8c]
mov dword ptr [esi + 024h], 03E8h
mov byte ptr [esi + 028h], 1
mov eax, dword ptr [esi + 0Ch]
mov ecx, dword ptr [eax + 014h]
fstp dword ptr [esp + 024h]
test ecx, ecx
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 8]
je short loc_6614b0
lea eax, [ecx + 030h]
jmp short loc_6614b3
loc_6614b0:
add eax, 4
loc_6614b3:
fadd dword ptr [eax + 8]
lea ecx, [esi + 014h]
fld dword ptr [esp + 024h]
push 028h
fadd dword ptr [eax + 4]
fld dword ptr [esp + 0Ch]
fadd dword ptr [eax]
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], edx
fstp dword ptr [esp + 010h]
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], eax
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 8], edx
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 024h], eax
test eax, eax
mov dword ptr [esp + 01Ch], 0
je short loc_661551
mov ecx, dword ptr ds:[unk_86fc80]
mov edx, dword ptr ds:[unk_86fc7c]
push ecx
mov ecx, dword ptr [esi + 0Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN35CTaskComplexTurnToFaceEntityOrCoordC2EP7CEntityff
pop esi
pop ebx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_66152c:
fstp st(0)
loc_66152e:
push ebx
mov ecx, offset g_ikChainMan
push 0
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
je short loc_661551
push 01F4h
push ebx
mov ecx, offset g_ikChainMan
push 0
call near ptr _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
loc_661551:
mov ecx, dword ptr [esp + 014h]
pop esi
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
