.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CInformFriendsEvent_obj:byte
extern _ZN22CInformGroupEventQueue20ms_informGroupEventsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN24CInformFriendsEventQueue5FlushEv
public loc_4ac2a6
public loc_4ac2b8
public loc_4ac2cc
.text segment byte public use32 'CODE'
_ZN24CInformFriendsEventQueue5FlushEv:
push esi
mov esi, offset CInformFriendsEvent_obj
loc_4ac2a6:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4ac2b8
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4ac2b8:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_4ac2cc
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 4], 0
loc_4ac2cc:
mov dword ptr [esi + 8], 0FFFFFFFFh
add esi, 0Ch
cmp esi, offset _ZN22CInformGroupEventQueue20ms_informGroupEventsE
jl short loc_4ac2a6
pop esi
ret
.text ends
end
