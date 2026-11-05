.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrNodeDoubleLinkdlEPv:near
extern _ZN6CWorld29ms_listObjectsWithControlCodeE:byte
public _ZN7CObject25RemoveFromControlCodeListEv
public loc_59f46e
public loc_59f47b
public loc_59f488
public loc_59f4a1
.text segment byte public use32 'CODE'
_ZN7CObject25RemoveFromControlCodeListEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0138h]
test eax, eax
je short loc_59f4a1
cmp dword ptr ds:[_ZN6CWorld29ms_listObjectsWithControlCodeE], eax
jne short loc_59f46e
mov ecx, dword ptr [eax + 4]
mov dword ptr ds:[_ZN6CWorld29ms_listObjectsWithControlCodeE], ecx
loc_59f46e:
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je short loc_59f47b
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
loc_59f47b:
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_59f488
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
loc_59f488:
mov ecx, dword ptr [esi + 0138h]
push ecx
call near ptr _ZN18CPtrNodeDoubleLinkdlEPv
add esp, 4
mov dword ptr [esi + 0138h], 0
loc_59f4a1:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
