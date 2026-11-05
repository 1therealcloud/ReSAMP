.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexSunbathe__m18
public loc_632114
public loc_632135
.text segment byte public use32 'CODE'
CTaskComplexSunbathe__m18:
push esi
mov esi, dword ptr [esp + 010h]
test esi, esi
push edi
mov edi, ecx
je short loc_632114
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 4]
cmp eax, 2
je short loc_632135
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
cmp eax, 3
je short loc_632135
loc_632114:
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [edi + 8]
mov eax, dword ptr [ecx]
push esi
push edx
mov edx, dword ptr [esp + 014h]
push edx
call dword ptr [eax + 018h]
test al, al
je short loc_632135
mov al, 1
mov byte ptr [edi + 010h], al
pop edi
pop esi
ret 0Ch
loc_632135:
pop edi
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
