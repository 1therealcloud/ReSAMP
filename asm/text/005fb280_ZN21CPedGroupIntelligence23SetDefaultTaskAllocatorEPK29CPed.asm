.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21CPedGroupIntelligence23SetDefaultTaskAllocatorEPK29CPedGroupDefaultTaskAllocator
public loc_5fb2a0
public loc_5fb2ac
.text segment byte public use32 'CODE'
_ZN21CPedGroupIntelligence23SetDefaultTaskAllocatorEPK29CPedGroupDefaultTaskAllocator:
mov eax, dword ptr [esp + 4]
push ebx
push esi
mov ebx, ecx
push edi
mov dword ptr [ebx + 028Ch], eax
lea esi, [ebx + 01F0h]
mov edi, 8
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5fb2a0:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5fb2ac
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5fb2ac:
mov dword ptr [esi], 0
add esi, 014h
dec edi
jne short loc_5fb2a0
mov ecx, dword ptr [ebx + 028Ch]
mov edx, dword ptr [ebx]
mov eax, dword ptr [ecx]
push 0
push edx
call dword ptr [eax]
pop edi
pop esi
pop ebx
ret 4
db 090h,090h,090h
.text ends
end
