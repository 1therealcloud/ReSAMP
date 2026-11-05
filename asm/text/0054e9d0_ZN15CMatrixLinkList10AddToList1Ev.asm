.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CMatrixLinkList10AddToList1Ev
public loc_54ea07
.text segment byte public use32 'CODE'
_ZN15CMatrixLinkList10AddToList1Ev:
mov eax, dword ptr [ecx + 01A0h]
lea edx, [ecx + 01A4h]
cmp eax, edx
je short loc_54ea07
mov edx, dword ptr [eax + 050h]
push esi
mov esi, dword ptr [eax + 04Ch]
mov dword ptr [edx + 04Ch], esi
mov edx, dword ptr [eax + 04Ch]
mov esi, dword ptr [eax + 050h]
mov dword ptr [edx + 050h], esi
mov edx, dword ptr [ecx + 050h]
mov dword ptr [eax + 050h], edx
mov edx, dword ptr [ecx + 050h]
mov dword ptr [edx + 04Ch], eax
mov dword ptr [eax + 04Ch], ecx
mov dword ptr [ecx + 050h], eax
pop esi
ret
loc_54ea07:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
