.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5f76c0
public loc_5f76d1
public loc_5f76f3
public loc_5f7705
public loc_5f771c
.text segment byte public use32 'CODE'
sub_5f76c0:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
xor esi, esi
add edi, 4
loc_5f76d1:
mov eax, dword ptr [edi - 4]
cmp eax, dword ptr [esp + 014h]
jne short loc_5f76f3
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5f76f3
mov edx, dword ptr [ecx]
call dword ptr [edx + 010h]
mov ebx, eax
mov eax, dword ptr [ebp]
mov ecx, ebp
call dword ptr [eax + 010h]
cmp eax, ebx
je short loc_5f7705
loc_5f76f3:
inc esi
add edi, 014h
cmp esi, 8
jl short loc_5f76d1
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 0Ch
loc_5f7705:
mov edx, dword ptr [esp + 01Ch]
lea ecx, [esi + esi*4]
lea esi, [edx + ecx*4 + 4]
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5f771c
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5f771c:
pop edi
mov dword ptr [esi], 0
pop esi
pop ebp
mov al, 1
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
