.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern _ZNK22CEventEditableResponse11WillRespondEv:near
extern sub_4ae100:near
extern sub_4b57a0:near
public _ZN21CPedGroupIntelligence8AddEventER6CEvent
public loc_5f7484
public loc_5f748b
public loc_5f74ce
public loc_5f74f2
public loc_5f750b
public loc_5f7522
public loc_5f7534
.text segment byte public use32 'CODE'
_ZN21CPedGroupIntelligence8AddEventER6CEvent:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
push edi
mov edi, ecx
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 02Fh
je short loc_5f748b
loc_5f7484:
pop edi
xor al, al
pop esi
ret 4
loc_5f748b:
mov eax, dword ptr [edi]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 018h]
test al, al
je short loc_5f7484
mov ecx, dword ptr [esi + 010h]
mov eax, dword ptr [edi]
mov edx, dword ptr [ecx]
push eax
call dword ptr [edx + 018h]
test al, al
je short loc_5f7484
mov ecx, dword ptr [esi + 010h]
mov edx, dword ptr [ecx]
call dword ptr [edx + 028h]
test eax, eax
je short loc_5f74ce
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 3
jne short loc_5f74ce
mov ecx, dword ptr [edi]
push eax
add ecx, 8
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
jne short loc_5f7484
loc_5f74ce:
push ebx
mov ebx, dword ptr [esi + 010h]
mov edx, dword ptr [ebx]
mov ecx, ebx
call dword ptr [edx + 024h]
test al, al
je short loc_5f74f2
mov eax, dword ptr [edi]
push eax
mov ecx, ebx
call near ptr sub_4b57a0
mov ecx, ebx
call near ptr _ZNK22CEventEditableResponse11WillRespondEv
test al, al
je short loc_5f7534
loc_5f74f2:
mov eax, dword ptr [edi + 8]
test eax, eax
mov ecx, esi
jne short loc_5f750b
mov edx, dword ptr [esi]
call dword ptr [edx + 010h]
pop ebx
mov dword ptr [edi + 8], eax
pop edi
mov al, 1
pop esi
ret 4
loc_5f750b:
push eax
call near ptr sub_4ae100
test al, al
je short loc_5f7534
mov ecx, dword ptr [edi + 8]
test ecx, ecx
je short loc_5f7522
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5f7522:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
pop ebx
mov dword ptr [edi + 8], eax
pop edi
mov al, 1
pop esi
ret 4
loc_5f7534:
pop ebx
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
