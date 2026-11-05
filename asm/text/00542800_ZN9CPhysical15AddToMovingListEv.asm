.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrNodeDoubleLinknwEj:near
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
public _ZN9CPhysical15AddToMovingListEv
public loc_542828
public loc_54282a
public loc_54284d
public loc_542852
.text segment byte public use32 'CODE'
_ZN9CPhysical15AddToMovingListEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0B4h]
test eax, eax
jne short loc_542852
test dword ptr [esi + 01Ch], 040000h
jne short loc_542852
push 0Ch
call near ptr _ZN18CPtrNodeDoubleLinknwEj
add esp, 4
test eax, eax
je short loc_542828
mov dword ptr [eax], esi
jmp short loc_54282a
loc_542828:
xor eax, eax
loc_54282a:
mov dword ptr [esi + 0B4h], eax
mov dword ptr [eax + 8], 0
mov ecx, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE]
test ecx, ecx
je short loc_54284d
mov dword ptr [ecx + 8], eax
loc_54284d:
mov dword ptr ds:[_ZN6CWorld23ms_listMovingEntityPtrsE], eax
loc_542852:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
