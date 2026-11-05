.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN22CInformGroupEventQueue20ms_informGroupEventsE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZNK19CPedGroupMembership8IsMemberEPK4CPed:near
extern sub_4b57a0:near
extern unk_a9b020:byte
extern unk_a9b0a0:byte
extern unk_c09928:byte
public sub_4b7cd0
public loc_4b7cf0
public loc_4b7d0d
public loc_4b7d15
public loc_4b7d23
public loc_4b7d56
public loc_4b7db5
public loc_4b7db7
public loc_4b7dd2
.text segment byte public use32 'CODE'
sub_4b7cd0:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 020h]
or ebp, 0FFFFFFFFh
mov dword ptr [esp + 010h], 0
mov esi, offset unk_a9b020
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4b7cf0:
mov eax, dword ptr [esp + 018h]
cmp dword ptr [esi - 8], eax
jne short loc_4b7d15
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx]
call dword ptr [edx + 4]
mov ebx, eax
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, ebx
jne short loc_4b7d23
loc_4b7d0d:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
pop ecx
ret
loc_4b7d15:
cmp ebp, -1
jne short loc_4b7d23
cmp dword ptr [esi], 0
jne short loc_4b7d23
mov ebp, dword ptr [esp + 010h]
loc_4b7d23:
mov edx, dword ptr [esp + 010h]
inc edx
add esi, 010h
cmp esi, offset unk_a9b0a0
mov dword ptr [esp + 010h], edx
jl short loc_4b7cf0
cmp ebp, -1
je short loc_4b7d0d
mov edx, dword ptr [edi]
mov ecx, edi
xor ebx, ebx
call dword ptr [edx + 4]
cmp eax, 024h
je short loc_4b7d56
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax + 4]
cmp eax, 025h
jne short loc_4b7db7
loc_4b7d56:
mov ecx, dword ptr [esp + 01Ch]
push ecx
mov ecx, edi
call near ptr sub_4b57a0
push -1
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax + 038h]
mov esi, dword ptr [esp + 01Ch]
imul ecx, ecx, 02D4h
add esp, 4
push esi
add ecx, offset unk_c09928
call near ptr _ZNK19CPedGroupMembership8IsMemberEPK4CPed
test al, al
jne short loc_4b7db5
cmp byte ptr [esi + 0484h], 2
je short loc_4b7db5
mov edx, dword ptr [edi + 014h]
mov eax, dword ptr [edx + 046Ch]
test ah, 1
je short loc_4b7db5
cmp word ptr [edi + 0Eh], 0C8h
je short loc_4b7db5
mov ebx, 01388h
jmp short loc_4b7db7
loc_4b7db5:
xor ebx, ebx
loc_4b7db7:
mov ecx, dword ptr [esp + 018h]
shl ebp, 4
add ebp, offset _ZN22CInformGroupEventQueue20ms_informGroupEventsE
test ecx, ecx
mov esi, ebp
mov dword ptr [esi], ecx
je short loc_4b7dd2
push esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_4b7dd2:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [esi + 8], edi
add ecx, ebx
pop edi
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 0Ch], ecx
pop esi
pop ebp
mov al, 1
pop ebx
pop ecx
ret
db 090h
.text ends
end
