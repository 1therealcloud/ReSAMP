.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTask_870480__m18
public loc_678abf
public loc_678ae8
public loc_678af0
public loc_678b0f
.text segment byte public use32 'CODE'
CTask_870480__m18:
push esi
push edi
mov edi, dword ptr [esp + 010h]
cmp edi, 2
mov esi, ecx
mov ecx, dword ptr [esi + 8]
jne short loc_678abf
mov eax, dword ptr [ecx]
pop edi
pop esi
mov dword ptr [esp + 8], 2
jmp dword ptr [eax + 018h]
loc_678abf:
cmp edi, 1
jne short loc_678af0
mov eax, dword ptr [ecx]
push ebx
xor bl, bl
call dword ptr [eax + 010h]
cmp eax, 0CFh
je short loc_678ae8
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [ecx]
push eax
mov eax, dword ptr [esp + 014h]
push edi
push eax
call dword ptr [edx + 018h]
mov bl, al
loc_678ae8:
mov al, bl
pop ebx
pop edi
pop esi
ret 0Ch
loc_678af0:
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
cmp eax, 0CFh
je short loc_678b0f
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edx
mov edx, dword ptr [esp + 010h]
push edi
push edx
call dword ptr [eax + 018h]
loc_678b0f:
pop edi
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
