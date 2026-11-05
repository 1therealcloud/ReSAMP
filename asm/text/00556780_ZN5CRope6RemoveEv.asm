.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
public _ZN5CRope6RemoveEv
public loc_5567c3
public loc_5567e6
public loc_5567f0
.text segment byte public use32 'CODE'
_ZN5CRope6RemoveEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0318h]
test eax, eax
mov byte ptr [esi + 0325h], 0
je short loc_5567c3
and dword ptr [eax + 040h], 0FDFFFFFFh
mov eax, dword ptr [esi + 0318h]
and dword ptr [eax + 040h], 07FFFFFFFh
mov eax, dword ptr [esi + 0314h]
mov dword ptr [esi + 0318h], 0
or dword ptr [eax + 01Ch], 1
mov byte ptr [esi + 0326h], 03Ch
loc_5567c3:
mov eax, dword ptr [esi + 0314h]
test eax, eax
je short loc_5567f0
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 0314h]
add esp, 4
test ecx, ecx
je short loc_5567e6
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5567e6:
mov dword ptr [esi + 0314h], 0
loc_5567f0:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
