.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16IKChainManager_c13IsArmPointingEiP4CPed:near
extern _ZN29CTaskSimplePlayHandSignalAnim9StartAnimEP4CPed:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern g_ikChainMan:byte
public _ZN29CTaskSimplePlayHandSignalAnim10ProcessPedEP4CPed
public loc_61bdd5
public loc_61bddc
public loc_61bde4
.text segment byte public use32 'CODE'
_ZN29CTaskSimplePlayHandSignalAnim10ProcessPedEP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
push 1
mov ecx, offset g_ikChainMan
call near ptr _ZN16IKChainManager_c13IsArmPointingEiP4CPed
test al, al
jne short loc_61bdd5
test byte ptr [esi + 0Ch], 1
jne short loc_61bdd5
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_61bde4
movzx eax, word ptr ds:[_ZN7CObject14nNoTempObjectsE]
inc eax
cmp eax, 096h
jl short loc_61bddc
loc_61bdd5:
pop edi
mov al, 1
pop esi
ret 4
loc_61bddc:
push edi
mov ecx, esi
call near ptr _ZN29CTaskSimplePlayHandSignalAnim9StartAnimEP4CPed
loc_61bde4:
mov al, byte ptr [esi + 0Ch]
pop edi
and al, 1
pop esi
ret 4
db 090h,090h
.text ends
end
