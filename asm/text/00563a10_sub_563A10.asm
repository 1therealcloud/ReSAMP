.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
public _sub_563A10
public loc_563a39
public loc_563a43
public loc_563a6d
public loc_563a76
.text segment byte public use32 'CODE'
_sub_563A10:
push esi
mov esi, dword ptr [esp + 8]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 3
je short loc_563a43
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_563a39
cmp al, 5
jae short loc_563a39
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_563a39:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
pop esi
ret
loc_563a43:
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
cmp eax, esi
jne short loc_563a6d
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_563a76
cmp al, 5
jae short loc_563a76
mov ecx, esi
pop esi
jmp near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_563a6d:
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
loc_563a76:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
