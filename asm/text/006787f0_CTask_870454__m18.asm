.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_870454__m18
public loc_67880f
public loc_678840
public loc_678860
.text segment byte public use32 'CODE'
CTask_870454__m18:
push ebx
mov ebx, dword ptr [esp + 0Ch]
cmp ebx, 2
push esi
mov esi, ecx
jne short loc_67880f
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
pop esi
pop ebx
mov dword ptr [esp + 8], 2
jmp dword ptr [eax + 018h]
loc_67880f:
push edi
mov edi, dword ptr [esp + 010h]
cmp dword ptr [edi + 0530h], 03Fh
je short loc_678860
test byte ptr [edi + 0474h], 040h
jne short loc_678860
cmp ebx, 1
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
jne short loc_678840
mov edx, dword ptr [esp + 018h]
push edx
push ebx
push edi
call dword ptr [eax + 018h]
pop edi
pop esi
pop ebx
ret 0Ch
loc_678840:
call dword ptr [eax + 010h]
cmp eax, 0CFh
je short loc_678860
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 8]
push eax
push ebx
mov dword ptr [esi + 014h], 0
mov edx, dword ptr [ecx]
push edi
call dword ptr [edx + 018h]
loc_678860:
pop edi
pop esi
xor al, al
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
