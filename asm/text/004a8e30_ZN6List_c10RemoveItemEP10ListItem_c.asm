.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN6List_c10RemoveItemEP10ListItem_c
public loc_4a8e42
public loc_4a8e45
public loc_4a8e59
.text segment byte public use32 'CODE'
_ZN6List_c10RemoveItemEP10ListItem_c:
push esi
mov esi, dword ptr [esp + 8]
mov edx, dword ptr [esi + 4]
test edx, edx
mov eax, dword ptr [esi]
je short loc_4a8e42
mov dword ptr [edx], eax
jmp short loc_4a8e45
loc_4a8e42:
mov dword ptr [ecx + 4], eax
loc_4a8e45:
test eax, eax
je short loc_4a8e59
mov dword ptr [eax + 4], edx
mov eax, dword ptr [ecx + 8]
lea edx, [eax - 1]
mov dword ptr [ecx + 8], edx
pop esi
ret 4
loc_4a8e59:
mov eax, dword ptr [esi + 4]
mov dword ptr [ecx], eax
mov eax, dword ptr [ecx + 8]
lea edx, [eax - 1]
mov dword ptr [ecx + 8], edx
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
