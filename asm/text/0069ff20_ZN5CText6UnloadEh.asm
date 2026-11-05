.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CMessages31ClearAllMessagesDisplayedByGameEh:near
extern _ZdaPv:near
public _ZN5CText6UnloadEh
public loc_69ff40
public loc_69ff56
public loc_69ff75
public loc_69ff8b
public loc_69ff9b
.text segment byte public use32 'CODE'
_ZN5CText6UnloadEh:
push ebx
push esi
xor ebx, ebx
push ebx
mov esi, ecx
call near ptr _ZN9CMessages31ClearAllMessagesDisplayedByGameEh
mov eax, dword ptr [esi]
add esp, 4
cmp eax, ebx
je short loc_69ff40
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi], ebx
loc_69ff40:
mov dword ptr [esi + 4], ebx
mov eax, dword ptr [esi + 8]
cmp eax, ebx
je short loc_69ff56
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi + 8], ebx
loc_69ff56:
cmp byte ptr [esp + 0Ch], bl
mov dword ptr [esi + 0Ch], ebx
mov byte ptr [esi + 022h], bl
jne short loc_69ff9b
mov eax, dword ptr [esi + 010h]
cmp eax, ebx
je short loc_69ff75
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi + 010h], ebx
loc_69ff75:
mov dword ptr [esi + 014h], ebx
mov eax, dword ptr [esi + 018h]
cmp eax, ebx
je short loc_69ff8b
push eax
call near ptr _ZdaPv
add esp, 4
mov dword ptr [esi + 018h], ebx
loc_69ff8b:
mov dword ptr [esi + 01Ch], ebx
lea eax, [esi + 024h]
mov byte ptr [esi + 023h], bl
xor ecx, ecx
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
loc_69ff9b:
pop esi
pop ebx
ret 4
.text ends
end
