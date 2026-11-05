.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CTaskManager16SetTaskSecondaryEP5CTaski:near
extern _ZN16IKChainManager_c13AbortPointArmEiP4CPedi:near
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZNK12CTaskManager20FindActiveTaskByTypeEi:near
extern _eh_handler_661570:near
extern dummy_661290:near
extern g_ikChainMan:byte
extern sub_6930f0:near
public CTask_86FB18__m28
public loc_6615be
public loc_66166c
public loc_66166e
public loc_661687
public loc_661691
public loc_6616a8
public loc_6616cf
.text segment byte public use32 'CODE'
CTask_86FB18__m28:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_661570
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
push edi
je near ptr loc_6616a8
mov al, byte ptr [esi + 028h]
test al, al
je near ptr loc_661691
test al, al
je near ptr loc_661691
mov al, byte ptr [esi + 029h]
test al, al
je short loc_6615be
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [esi + 020h], eax
mov byte ptr [esi + 029h], 0
loc_6615be:
mov ecx, dword ptr [esi + 024h]
mov ebp, dword ptr [esi + 020h]
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add ecx, ebp
cmp edi, ecx
sbb al, al
inc al
test al, al
je near ptr loc_661691
mov al, byte ptr [esi + 010h]
test al, al
mov ebp, dword ptr [esp + 028h]
jne near ptr loc_661687
mov eax, dword ptr [esi + 02Ch]
test eax, eax
je near ptr loc_661687
mov edx, dword ptr [esi + 0Ch]
mov eax, dword ptr [edx + 047Ch]
push 0133h
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager20FindActiveTaskByTypeEi
test eax, eax
je short loc_661687
mov ecx, dword ptr [esi + 0Ch]
mov edi, dword ptr [eax + 8]
push 0
push ecx
mov ecx, eax
call near ptr sub_6930f0
push 03Ch
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 028h], eax
test eax, eax
mov dword ptr [esp + 020h], 0
je short loc_66166c
push 1
push 0
push 0BFh
push 010h
push 6
lea edx, [esp + 020h]
push edx
push edi
mov ecx, eax
call near ptr _ZN21CTaskSimpleHoldEntityC2EP7CEntityPK7CVectorhhPKcS6_i
jmp short loc_66166e
loc_66166c:
xor eax, eax
loc_66166e:
mov ecx, dword ptr [ebp + 047Ch]
push 4
push eax
add ecx, 4
mov dword ptr [esp + 028h], 0FFFFFFFFh
call near ptr _ZN12CTaskManager16SetTaskSecondaryEP5CTaski
loc_661687:
push ebp
mov ecx, esi
call near ptr dummy_661290
jmp short loc_6616cf
loc_661691:
mov eax, dword ptr [esi + 8]
pop edi
pop esi
pop ebp
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
loc_6616a8:
mov esi, dword ptr [esp + 028h]
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
je short loc_6616cf
push 01F4h
push esi
push 0
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13AbortPointArmEiP4CPedi
loc_6616cf:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
xor eax, eax
pop ebp
mov dword ptr fs:[0], ecx
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
