.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d2be0:near
extern sub_7d2e30:near
extern sub_7dec70:near
extern sub_7df8b0:near
public sub_7db810
public loc_7db843
public loc_7db851
public loc_7db880
public loc_7db8a3
public loc_7db8b7
public loc_7db8f3
public loc_7db8ff
.text segment byte public use32 'CODE'
sub_7db810:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [edi]
test esi, esi
je short loc_7db843
mov edi, dword ptr [edi + 4]
test edi, edi
jbe near ptr loc_7db8ff
mov ebx, dword ptr [esp + 010h]
push edi
push esi
push ebx
call near ptr sub_7d2e30
push edi
push esi
push ebx
call near ptr sub_7d2be0
add esp, 018h
pop edi
pop esi
pop ebx
ret
loc_7db843:
mov eax, dword ptr [edi + 8]
mov esi, dword ptr [esp + 010h]
xor ebx, ebx
test eax, eax
jle short loc_7db8a3
push ebp
loc_7db851:
mov ecx, dword ptr [edi + 010h]
mov eax, dword ptr [esi + 0B0h]
mov dword ptr [esp + 014h], eax
mov ebp, dword ptr [ecx + ebx*4]
test ebp, ebp
je short loc_7db880
test eax, eax
jbe short loc_7db880
push eax
push ebp
push esi
call near ptr sub_7d2e30
mov edx, dword ptr [esp + 020h]
push edx
push ebp
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7db880:
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr [eax + ebx*4]
push ecx
push esi
call near ptr sub_7dec70
mov edx, dword ptr [edi + 010h]
add esp, 8
mov dword ptr [edx + ebx*4], 0
mov eax, dword ptr [edi + 8]
inc ebx
cmp ebx, eax
jl short loc_7db851
pop ebp
loc_7db8a3:
mov eax, dword ptr [edi + 0Ch]
test eax, eax
je short loc_7db8b7
mov eax, dword ptr [edi + 010h]
push eax
push esi
call near ptr sub_7dec70
add esp, 8
loc_7db8b7:
mov dword ptr [edi + 010h], 0
mov ecx, dword ptr [esi + 084h]
mov eax, dword ptr [esi + 0B0h]
cmp ecx, eax
jae short loc_7db8f3
mov edi, dword ptr [esi + 0ACh]
sub eax, ecx
test edi, edi
mov ebx, eax
je short loc_7db8f3
test ebx, ebx
jbe short loc_7db8f3
push ebx
push edi
push esi
call near ptr sub_7d2e30
push ebx
push edi
push esi
call near ptr sub_7d2be0
add esp, 018h
loc_7db8f3:
add esi, 074h
push esi
call near ptr sub_7df8b0
add esp, 4
loc_7db8ff:
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
