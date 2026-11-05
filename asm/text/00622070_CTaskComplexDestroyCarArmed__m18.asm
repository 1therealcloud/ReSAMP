.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexDestroyCarArmed__m18
public loc_622083
.text segment byte public use32 'CODE'
CTaskComplexDestroyCarArmed__m18:
mov eax, dword ptr [esp + 8]
cmp eax, 1
je short loc_622083
cmp eax, 2
je short loc_622083
xor al, al
ret 0Ch
loc_622083:
mov ecx, dword ptr [ecx + 8]
mov edx, dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 010h]
push esi
push eax
mov eax, dword ptr [esp + 010h]
push eax
call dword ptr [edx + 018h]
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
