.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern _ZNK6CEvent17TakesPriorityOverERKS_:near
public _ZNK16CEventGunAimedAt17TakesPriorityOverERK6CEvent
public loc_4b0854
public loc_4b0873
public loc_4b087a
.text segment byte public use32 'CODE'
_ZNK16CEventGunAimedAt17TakesPriorityOverERK6CEvent:
push esi
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
je short loc_4b087a
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_4b087a
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 028h]
mov ecx, dword ptr [edi + 014h]
mov edx, dword ptr [esi]
cmp eax, ecx
mov ecx, esi
jne short loc_4b0854
call dword ptr [edx + 8]
mov esi, eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 8]
xor ecx, ecx
cmp eax, esi
setge cl
pop edi
mov al, cl
pop esi
ret 4
loc_4b0854:
call dword ptr [edx + 4]
cmp eax, 9
je short loc_4b0873
cmp eax, 024h
je short loc_4b0873
cmp eax, 027h
je short loc_4b0873
push esi
mov ecx, edi
call near ptr _ZNK6CEvent17TakesPriorityOverERKS_
pop edi
pop esi
ret 4
loc_4b0873:
pop edi
mov al, 1
pop esi
ret 4
loc_4b087a:
mov ecx, dword ptr [esp + 0Ch]
mov eax, dword ptr [ecx]
call dword ptr [eax + 8]
mov edx, dword ptr [edi]
mov ecx, edi
mov esi, eax
call dword ptr [edx + 8]
xor ecx, ecx
cmp eax, esi
setge cl
pop edi
mov al, cl
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
