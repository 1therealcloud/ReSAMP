.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTaskSimpleUseGun7AbortIKEP4CPed:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public sub_624dc0
public loc_624e1c
public loc_624e2a
.text segment byte public use32 'CODE'
sub_624dc0:
mov edx, dword ptr [esp + 010h]
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 014h]
lea eax, [esi + 020h]
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov dx, word ptr [esp + 024h]
mov dword ptr [eax + 8], ecx
mov eax, dword ptr [esp + 0Ch]
push edi
xor ebx, ebx
push eax
mov ecx, esi
mov word ptr [esi + 034h], dx
mov word ptr [esi + 036h], bx
mov byte ptr [esi + 038h], 0FFh
mov byte ptr [esi + 0Ch], bl
call near ptr _ZN17CTaskSimpleUseGun7AbortIKEP4CPed
mov ecx, dword ptr [esi + 01Ch]
mov edi, dword ptr [esp + 014h]
mov byte ptr [esi + 039h], bl
mov byte ptr [esi + 03Ah], bl
add esi, 01Ch
cmp edi, ecx
je short loc_624e2a
cmp ecx, ebx
je short loc_624e1c
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_624e1c:
cmp edi, ebx
mov dword ptr [esi], edi
je short loc_624e2a
push esi
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_624e2a:
pop edi
pop esi
pop ebx
ret 01Ch
.text ends
end
