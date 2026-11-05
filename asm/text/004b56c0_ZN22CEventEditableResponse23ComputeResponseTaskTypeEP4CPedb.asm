.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z:near
extern sub_4abac0:near
extern sub_606e70:near
public _ZN22CEventEditableResponse23ComputeResponseTaskTypeEP4CPedb
public loc_4b5727
.text segment byte public use32 'CODE'
_ZN22CEventEditableResponse23ComputeResponseTaskTypeEP4CPedb:
push ebp
push esi
mov esi, ecx
cmp word ptr [esi + 0Eh], 0C8h
lea ebp, [esi + 0Eh]
jne short loc_4b5727
mov eax, dword ptr [esi]
push ebx
push edi
call dword ptr [eax + 4]
mov edi, dword ptr [esp + 014h]
push edi
push esi
mov ebx, eax
call near ptr sub_4abac0
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [edi + 046Ch]
add esp, 8
add esi, 010h
push esi
push ebp
push edx
push -1
push 012Ch
shr ecx, 8
and cl, 1
push 04B0h
mov byte ptr [esp + 02Ch], cl
mov ecx, dword ptr [esp + 02Ch]
push 06A4h
push ecx
push eax
push ebx
push edi
call near ptr ?getInstance@CDecisionMakerMgr@@SAPAV1@@Z
mov ecx, eax
call near ptr sub_606e70
pop edi
pop ebx
loc_4b5727:
pop esi
pop ebp
ret 8
db 090h,090h,090h,090h
.text ends
end
