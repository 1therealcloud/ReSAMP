.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
public _ZNK21CEventAcquaintancePed17TakesPriorityOverERK6CEvent
public loc_4af91d
public loc_4af91f
public loc_4af92d
public loc_4af92f
public loc_4af93e
public loc_4af946
.text segment byte public use32 'CODE'
_ZNK21CEventAcquaintancePed17TakesPriorityOverERK6CEvent:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, dword ptr [edi]
mov esi, ecx
mov ecx, edi
call dword ptr [eax + 4]
mov edx, dword ptr [esi]
mov ecx, esi
mov ebx, eax
call dword ptr [edx + 4]
cmp ebx, eax
jne short loc_4af946
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
je short loc_4af91d
call near ptr _ZNK4CPed8IsPlayerEv
mov bl, al
jmp short loc_4af91f
loc_4af91d:
xor bl, bl
loc_4af91f:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_4af92d
call near ptr _ZNK4CPed8IsPlayerEv
jmp short loc_4af92f
loc_4af92d:
xor al, al
loc_4af92f:
test bl, bl
je short loc_4af93e
pop edi
test al, al
pop esi
sete al
pop ebx
ret 4
loc_4af93e:
pop edi
pop esi
xor al, al
pop ebx
ret 4
loc_4af946:
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
mov edx, dword ptr [esi]
mov ecx, esi
mov edi, eax
call dword ptr [edx + 8]
xor ecx, ecx
cmp eax, edi
pop edi
setge cl
pop esi
mov al, cl
pop ebx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
