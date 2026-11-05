.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba1768:byte
public _ZN7CEntity19CleanUpOldReferenceEPPS_
public loc_571a10
public loc_571a20
public loc_571a38
.text segment byte public use32 'CODE'
_ZN7CEntity19CleanUpOldReferenceEPPS_:
mov eax, dword ptr [ecx + 024h]
add ecx, 024h
test eax, eax
je short loc_571a38
mov edx, dword ptr [esp + 4]
mov edi, edi
loc_571a10:
cmp dword ptr [eax + 4], edx
je short loc_571a20
mov ecx, eax
mov eax, dword ptr [eax]
test eax, eax
jne short loc_571a10
ret 4
loc_571a20:
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov ecx, dword ptr ds:[unk_ba1768]
mov dword ptr [eax], ecx
mov dword ptr ds:[unk_ba1768], eax
mov dword ptr [eax + 4], 0
loc_571a38:
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
