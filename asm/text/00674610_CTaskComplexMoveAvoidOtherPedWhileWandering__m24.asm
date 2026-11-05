.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _eh_handler_674610:near
extern g_ikChainMan:byte
extern sub_66a7b0:near
extern sub_672080:near
extern unk_86fc78:byte
public CTaskComplexMoveAvoidOtherPedWhileWandering__m24
public loc_674651
public loc_674662
public loc_674665
public loc_6746bb
public loc_6746d7
public loc_67471c
public loc_67471e
.text segment byte public use32 'CODE'
CTaskComplexMoveAvoidOtherPedWhileWandering__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_674610
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_674651
mov eax, dword ptr [esp + 028h]
and dword ptr [eax + 0478h], 0FFFFFFBFh
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
loc_674651:
push edi
mov edi, dword ptr [esp + 02Ch]
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_674662
add eax, 030h
jmp short loc_674665
loc_674662:
lea eax, [edi + 4]
loc_674665:
mov edx, dword ptr [eax]
lea ecx, [esi + 010h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
lea ecx, [esp + 8]
push ecx
push edi
mov ecx, esi
call near ptr sub_672080
lea edx, [esp + 8]
push edx
push edi
mov ecx, esi
call near ptr sub_66a7b0
test al, al
jne short loc_6746d7
test byte ptr [esi + 05Ch], 1
je short loc_6746bb
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_6746bb
push 0FAh
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_6746bb:
and dword ptr [edi + 0478h], 0FFFFFFBFh
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 014h]
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
loc_6746d7:
mov eax, dword ptr [edi + 0478h]
or eax, 040h
push 030h
mov dword ptr [edi + 0478h], eax
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 02Ch], eax
test eax, eax
mov dword ptr [esp + 024h], 0
je short loc_67471c
mov ecx, dword ptr ds:[unk_86fc78]
push 0
push 0
push ecx
mov ecx, dword ptr [esi + 058h]
lea edx, [esi + 028h]
push edx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
jmp short loc_67471e
loc_67471c:
xor eax, eax
loc_67471e:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 04Ch], edx
mov dword ptr [esi + 050h], 07D0h
mov byte ptr [esi + 054h], 1
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
