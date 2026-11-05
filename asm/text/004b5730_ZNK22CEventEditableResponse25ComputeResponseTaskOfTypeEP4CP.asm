.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z:near
extern sub_4abac0:near
extern sub_606e70:near
public _ZNK22CEventEditableResponse25ComputeResponseTaskOfTypeEP4CPedi
.text segment byte public use32 'CODE'
_ZNK22CEventEditableResponse25ComputeResponseTaskOfTypeEP4CPedi:
sub esp, 8
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi]
push edi
call dword ptr [eax + 4]
mov edi, dword ptr [esp + 018h]
push edi
push esi
mov ebx, eax
call near ptr sub_4abac0
mov ecx, dword ptr [edi + 046Ch]
mov esi, dword ptr [esp + 024h]
add esp, 8
shr ecx, 8
and cl, 1
mov byte ptr [esp + 018h], cl
lea edx, [esp + 010h]
push edx
mov edx, dword ptr [esp + 01Ch]
lea ecx, [esp + 010h]
push ecx
push 0
push esi
push -1
push -1
push -1
push edx
push eax
push ebx
push edi
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov ecx, eax
call near ptr sub_606e70
movsx eax, word ptr [esp + 0Ch]
xor ecx, ecx
cmp esi, eax
pop edi
sete cl
pop esi
mov al, cl
pop ebx
add esp, 8
ret 8
db 090h
.text ends
end
