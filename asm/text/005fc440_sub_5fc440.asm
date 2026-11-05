.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5fc200:near
public sub_5fc440
public loc_5fc450
public loc_5fc45c
public loc_5fc473
public loc_5fc47f
.text segment byte public use32 'CODE'
sub_5fc440:
push ebx
push esi
mov ebx, ecx
push edi
lea esi, [ebx + 010h]
mov edi, 8
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5fc450:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5fc45c
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5fc45c:
mov dword ptr [esi], 0
add esi, 014h
dec edi
jne short loc_5fc450
lea esi, [ebx + 0B0h]
mov edi, 8
loc_5fc473:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_5fc47f
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5fc47f:
mov dword ptr [esi], 0
add esi, 014h
dec edi
jne short loc_5fc473
mov eax, dword ptr [ebx]
mov ecx, dword ptr [ebx + 4]
push eax
push ecx
call near ptr sub_5fc200
add esp, 8
pop edi
pop esi
pop ebx
ret
db 090h,090h
.text ends
end
