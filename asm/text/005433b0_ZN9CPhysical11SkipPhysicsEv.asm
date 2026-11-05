.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN9CPhysical11SkipPhysicsEv
public loc_5433d0
public loc_54341e
public loc_543482
.text segment byte public use32 'CODE'
_ZN9CPhysical11SkipPhysicsEv:
sub esp, 0Ch
push esi
mov esi, ecx
mov al, byte ptr [esi + 036h]
mov cl, al
and cl, 7
cmp cl, 3
push edi
je short loc_5433d0
cmp cl, 2
je short loc_5433d0
and dword ptr [esi + 040h], 0FFFFFEFFh
loc_5433d0:
mov edi, dword ptr [esi + 01Ch]
and edi, 0FFFFEF97h
and al, 0F8h
cmp al, 010h
mov dword ptr [esi + 01Ch], edi
je near ptr loc_543482
mov ecx, dword ptr [esi + 040h]
and ecx, 0FFFFFDFFh
lea edi, [esi + 0DCh]
mov dword ptr [esi + 040h], ecx
mov ecx, dword ptr [edi]
test ecx, ecx
mov byte ptr [esi + 0B9h], 0
mov word ptr [esi + 0F8h], 0
mov dword ptr [esi + 0D8h], 0
je short loc_54341e
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_54341e:
lea eax, [esi + 068h]
mov dword ptr [esp + 8], 0
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax], ecx
mov dword ptr [esp + 0Ch], 0
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 8], 0
mov edx, dword ptr [esp + 8]
add esi, 05Ch
mov dword ptr [eax + 8], ecx
mov dword ptr [esp + 0Ch], 0
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi], edx
mov dword ptr [esp + 010h], 0
mov ecx, dword ptr [esp + 010h]
mov dword ptr [esi + 4], eax
mov dword ptr [edi], 0
mov dword ptr [esi + 8], ecx
loc_543482:
pop edi
pop esi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
