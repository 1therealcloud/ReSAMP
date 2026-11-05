.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN19CInformFriendsEvent5FlushEv
public loc_4ac105
public loc_4ac119
.text segment byte public use32 'CODE'
_ZN19CInformFriendsEvent5FlushEv:
push esi
mov esi, ecx
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4ac105
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4ac105:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_4ac119
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 4], 0
loc_4ac119:
mov dword ptr [esi + 8], 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
