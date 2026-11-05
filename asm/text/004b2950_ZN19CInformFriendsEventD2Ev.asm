.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
public _ZN19CInformFriendsEventD2Ev
public loc_4b2965
public loc_4b2979
.text segment byte public use32 'CODE'
_ZN19CInformFriendsEventD2Ev:
push esi
mov esi, ecx
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_4b2965
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
loc_4b2965:
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_4b2979
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
mov dword ptr [esi + 4], 0
loc_4b2979:
mov dword ptr [esi + 8], 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
