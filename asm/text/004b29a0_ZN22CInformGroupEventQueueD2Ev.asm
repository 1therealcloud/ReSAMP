.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN22CInformGroupEventQueueD2Ev
public loc_4b29b5
public loc_4b29c9
.text segment byte public use32 'CODE'
_ZN22CInformGroupEventQueueD2Ev:
push esi
mov esi, ecx
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4b29b5
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4b29b5:
mov ecx, dword ptr [esi + 8]
test ecx, ecx
je short loc_4b29c9
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 8], 0
loc_4b29c9:
mov dword ptr [esi + 0Ch], 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
