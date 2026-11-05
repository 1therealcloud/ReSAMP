.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrNodeDoubleLinkdlEPv:near
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
public _ZN9CPhysical20RemoveFromMovingListEv
public loc_54287e
public loc_54288b
public loc_542898
public loc_5428b1
.text segment byte public use32 'CODE'
_ZN9CPhysical20RemoveFromMovingListEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0B4h]
test eax, eax
je short loc_5428b1
cmp dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE], eax
jne short loc_54287e
mov ecx, dword ptr [eax + 4]
mov dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE], ecx
loc_54287e:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_54288b
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
loc_54288b:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_542898
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
loc_542898:
mov ecx, dword ptr [esi + 0B4h]
push ecx
call near ptr _ZN18CPtrNodeDoubleLinkdlEPv
add esp, 4
mov dword ptr [esi + 0B4h], 0
loc_5428b1:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
