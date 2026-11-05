.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RpAtomicForAllWorldSectors
public loc_75107a
public loc_751090
.text segment byte public use32 'CODE'
_RpAtomicForAllWorldSectors:
mov eax, dword ptr [esp + 4]
push ebx
push ebp
push esi
push edi
lea edi, [eax + 064h]
mov eax, dword ptr [eax + 064h]
cmp eax, edi
je short loc_751090
mov ebx, dword ptr [esp + 01Ch]
mov ebp, dword ptr [esp + 018h]
loc_75107a:
mov ecx, dword ptr [eax + 8]
mov esi, dword ptr [eax]
push ebx
push ecx
call ebp
add esp, 8
test eax, eax
je short loc_751090
cmp esi, edi
mov eax, esi
jne short loc_75107a
loc_751090:
mov eax, dword ptr [esp + 014h]
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
