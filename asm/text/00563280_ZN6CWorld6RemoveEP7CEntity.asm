.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CPhysical20RemoveFromMovingListEv:near
public _ZN6CWorld6RemoveEP7CEntity
public loc_5632a1
.text segment byte public use32 'CODE'
_ZN6CWorld6RemoveEP7CEntity:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_5632a1
cmp al, 5
jae short loc_5632a1
mov ecx, esi
pop esi
jmp near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5632a1:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
