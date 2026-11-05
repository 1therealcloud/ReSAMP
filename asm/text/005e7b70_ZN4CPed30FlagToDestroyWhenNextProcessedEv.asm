.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21IsVehiclePointerValidP8CVehicle:near
extern _ZN11CCoverPoint23ReleaseCoverPointForPedEP4CPed:near
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CRadar18ClearBlipForEntityE9eBlipTypei:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN8CVehicle15RemovePassengerEP4CPed:near
public _ZN4CPed30FlagToDestroyWhenNextProcessedEv
public loc_5e7bbd
public loc_5e7bd8
public loc_5e7bf3
public loc_5e7bfb
public loc_5e7c28
public loc_5e7c51
public loc_5e7c90
public loc_5e7c9d
public loc_5e7ca7
public loc_5e7ca8
.text segment byte public use32 'CODE'
_ZN4CPed30FlagToDestroyWhenNextProcessedEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 01Ch]
mov eax, dword ptr [esi + 046Ch]
or ecx, 0800h
test ah, 1
mov dword ptr [esi + 01Ch], ecx
je near ptr loc_5e7ca8
mov eax, dword ptr [esi + 058Ch]
test eax, eax
push edi
lea edi, [esi + 058Ch]
je near ptr loc_5e7ca7
mov ecx, dword ptr [eax + 0460h]
cmp ecx, esi
lea edx, [eax + 0460h]
jne short loc_5e7bf3
test ecx, ecx
je short loc_5e7bbd
push edx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5e7bbd:
mov eax, dword ptr [edi]
mov dword ptr [eax + 0460h], 0
mov eax, dword ptr [esi + 0598h]
test eax, eax
je short loc_5e7bd8
cmp eax, 1
jne short loc_5e7bfb
loc_5e7bd8:
mov eax, dword ptr [edi]
mov cl, byte ptr [eax + 036h]
and cl, 0F8h
cmp cl, 028h
je short loc_5e7bfb
mov dl, byte ptr [eax + 036h]
and dl, 7
or dl, 020h
mov byte ptr [eax + 036h], dl
jmp short loc_5e7bfb
loc_5e7bf3:
push esi
mov ecx, eax
call near ptr _ZN8CVehicle15RemovePassengerEP4CPed
loc_5e7bfb:
mov edx, dword ptr [esi + 046Ch]
mov eax, dword ptr [edi]
and edx, 0FFFFFEFFh
push eax
mov dword ptr [esi + 046Ch], edx
call near ptr _Z21IsVehiclePointerValidP8CVehicle
add esp, 4
test al, al
je short loc_5e7c28
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5e7c28
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5e7c28:
cmp byte ptr [esi + 0484h], 2
mov dword ptr [edi], 0
jne short loc_5e7c9d
mov ecx, dword ptr [esi + 0788h]
test ecx, ecx
je short loc_5e7c51
push esi
call near ptr _ZN11CCoverPoint23ReleaseCoverPointForPedEP4CPed
mov dword ptr [esi + 0788h], 0
loc_5e7c51:
mov eax, dword ptr [esi + 0474h]
test ah, 020h
je short loc_5e7c90
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov edx, dword ptr [edi]
mov ecx, esi
sub ecx, edx
mov eax, 041EE7CA7h
imul ecx
mov eax, dword ptr [edi + 4]
sar edx, 9
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
movzx ecx, byte ptr [eax + edx*1]
shl edx, 8
add ecx, edx
push ecx
push 2
call near ptr _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
add esp, 8
loc_5e7c90:
pop edi
mov dword ptr [esi + 0530h], 037h
pop esi
ret
loc_5e7c9d:
mov dword ptr [esi + 0530h], 0
loc_5e7ca7:
pop edi
loc_5e7ca8:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
