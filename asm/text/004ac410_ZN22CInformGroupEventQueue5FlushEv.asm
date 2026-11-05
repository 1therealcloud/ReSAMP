.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CInformGroupEventQueue20ms_informGroupEventsE:byte
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern unk_a9b098:byte
public _ZN22CInformGroupEventQueue5FlushEv
public loc_4ac416
public loc_4ac428
public loc_4ac43c
.text segment byte public use32 'CODE'
_ZN22CInformGroupEventQueue5FlushEv:
push esi
mov esi, offset _ZN22CInformGroupEventQueue20ms_informGroupEventsE
loc_4ac416:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4ac428
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4ac428:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_4ac43c
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 8], 0
loc_4ac43c:
mov dword ptr [esi + 0Ch], 0FFFFFFFFh
add esi, 010h
cmp esi, offset unk_a9b098
jl short loc_4ac416
pop esi
ret
.text ends
end
