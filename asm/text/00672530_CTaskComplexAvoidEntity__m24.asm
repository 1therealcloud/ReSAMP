.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c11AbortLookAtEP4CPedi:near
extern _ZN16IKChainManager_c9IsLookingEP4CPed:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _eh_handler_672530:near
extern _sub_66FD30:near
extern g_ikChainMan:byte
extern unk_86fc78:byte
public CTaskComplexAvoidEntity__m24
public loc_672559
public loc_67255c
public loc_6725a0
public loc_6725b5
.text segment byte public use32 'CODE'
CTaskComplexAvoidEntity__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_672530
push eax
mov dword ptr fs:[0], esp
push esi
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 014h]
test eax, eax
mov esi, ecx
je short loc_672559
add eax, 030h
jmp short loc_67255c
loc_672559:
lea eax, [edi + 4]
loc_67255c:
mov edx, dword ptr [eax]
lea ecx, [esi + 014h]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
push edi
mov ecx, esi
call near ptr _sub_66FD30
test al, al
jne short loc_6725b5
test byte ptr [esi + 050h], 1
je short loc_6725a0
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c9IsLookingEP4CPed
test al, al
je short loc_6725a0
push 0FAh
push edi
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c11AbortLookAtEP4CPedi
loc_6725a0:
xor eax, eax
mov ecx, dword ptr [esp + 8]
mov dword ptr fs:[0], ecx
pop edi
pop esi
add esp, 0Ch
ret 4
loc_6725b5:
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 018h], eax
test eax, eax
mov dword ptr [esp + 010h], 0
je short loc_6725a0
mov ecx, dword ptr ds:[unk_86fc78]
push 0
push 0
push ecx
mov ecx, dword ptr [esi + 010h]
lea edx, [esi + 02Ch]
push edx
push ecx
mov ecx, eax
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
mov ecx, dword ptr [esp + 8]
pop edi
mov dword ptr fs:[0], ecx
pop esi
add esp, 0Ch
ret 4
db 090h,090h,090h,090h
.text ends
end
