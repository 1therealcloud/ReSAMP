.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CTaskSimpleUseGun7AbortIKEP4CPed:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public sub_61e040
public loc_61e061
public loc_61e06f
public loc_61e083
public loc_61e08f
.text segment byte public use32 'CODE'
sub_61e040:
push ebp
mov ebp, dword ptr [esp + 0Ch]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 01Ch]
cmp ebp, ecx
push edi
lea edi, [esi + 01Ch]
mov byte ptr [esi + 9], 1
je short loc_61e083
test ecx, ecx
je short loc_61e061
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_61e061:
test ebp, ebp
mov dword ptr [edi], ebp
je short loc_61e06f
push edi
mov ecx, ebp
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_61e06f:
mov eax, dword ptr [esp + 010h]
push eax
mov ecx, esi
call near ptr _ZN17CTaskSimpleUseGun7AbortIKEP4CPed
mov byte ptr [esi + 039h], 0
mov byte ptr [esi + 03Ah], 0
loc_61e083:
mov al, byte ptr [esp + 018h]
cmp al, byte ptr [esi + 0Fh]
jle short loc_61e08f
mov byte ptr [esi + 0Fh], al
loc_61e08f:
pop edi
pop esi
mov al, 1
pop ebp
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
