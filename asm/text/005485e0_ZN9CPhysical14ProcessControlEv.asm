.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN9CPhysical12ApplyGravityEv:near
extern _ZN9CPhysical13ApplyFrictionEv:near
extern _ZN9CPhysical18ApplyAirResistanceEv:near
public _ZN9CPhysical14ProcessControlEv
public loc_5485f8
public loc_548642
public loc_54865f
public loc_54866f
.text segment byte public use32 'CODE'
_ZN9CPhysical14ProcessControlEv:
push esi
mov esi, ecx
mov al, byte ptr [esi + 036h]
mov cl, al
and cl, 7
cmp cl, 3
push edi
je short loc_5485f8
and dword ptr [esi + 040h], 0FFFFFEFFh
loc_5485f8:
mov edi, dword ptr [esi + 01Ch]
and edi, 0FFFFEF97h
and al, 0F8h
cmp al, 010h
mov dword ptr [esi + 01Ch], edi
je short loc_54866f
mov ecx, dword ptr [esi + 040h]
and ecx, 0BFFFFDFFh
lea edi, [esi + 0DCh]
mov dword ptr [esi + 040h], ecx
mov ecx, dword ptr [edi]
test ecx, ecx
mov byte ptr [esi + 0B9h], 0
mov word ptr [esi + 0F8h], 0
mov dword ptr [esi + 0D8h], 0
je short loc_548642
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_548642:
mov ecx, esi
mov dword ptr [edi], 0
call near ptr _ZN9CPhysical13ApplyFrictionEv
mov eax, dword ptr [esi + 0FCh]
test eax, eax
je short loc_54865f
test byte ptr [esi + 040h], 040h
je short loc_54866f
loc_54865f:
mov ecx, esi
call near ptr _ZN9CPhysical12ApplyGravityEv
pop edi
mov ecx, esi
pop esi
jmp near ptr _ZN9CPhysical18ApplyAirResistanceEv
loc_54866f:
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
