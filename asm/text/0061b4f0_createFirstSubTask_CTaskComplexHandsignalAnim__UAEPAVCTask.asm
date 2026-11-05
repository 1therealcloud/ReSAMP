.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern g_ikChainMan:byte
extern sub_61b2f0:near
extern sub_61b460:near
public ?createFirstSubTask@CTaskComplexHandsignalAnim@@UAEPAVCTask@@PAVCPed@@@Z
public loc_61b522
public loc_61b529
public loc_61b53c
public loc_61b555
.text segment byte public use32 'CODE'
?createFirstSubTask@CTaskComplexHandsignalAnim@@UAEPAVCTask@@PAVCPed@@@Z:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
push 1
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
jne short loc_61b522
mov eax, dword ptr [esi + 0Ch]
or edx, 0FFFFFFFFh
cmp eax, edx
jne short loc_61b529
push edi
mov ecx, esi
call near ptr sub_61b460
cmp eax, edx
mov dword ptr [esi + 0Ch], eax
jne short loc_61b529
loc_61b522:
pop edi
xor eax, eax
pop esi
ret 4
loc_61b529:
movsx eax, word ptr [edi + 022h]
sub eax, 067h
je short loc_61b53c
sub eax, 2
je short loc_61b53c
sub eax, 2
jne short loc_61b555
loc_61b53c:
mov al, byte ptr [esi + 014h]
or al, 8
push 0CBh
mov ecx, esi
mov byte ptr [esi + 014h], al
call near ptr sub_61b2f0
pop edi
pop esi
ret 4
loc_61b555:
mov al, byte ptr [esi + 014h]
and al, 0F7h
push 0CBh
mov ecx, esi
mov byte ptr [esi + 014h], al
call near ptr sub_61b2f0
pop edi
pop esi
ret 4
db 090h,090h
.text ends
end
