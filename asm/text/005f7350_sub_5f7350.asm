.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5e95b0:near
public sub_5f7350
public loc_5f7360
public loc_5f73a6
public loc_5f73ab
public loc_5f73b5
public loc_5f73c5
public loc_5f73d8
public loc_5f73ee
.text segment byte public use32 'CODE'
sub_5f7350:
push ebx
push esi
push edi
mov edi, ecx
lea esi, [edi + 0ACh]
mov ebx, 8
loc_5f7360:
lea ecx, [esi - 0A0h]
call near ptr sub_5e95b0
mov ecx, esi
call near ptr sub_5e95b0
lea ecx, [esi + 0140h]
call near ptr sub_5e95b0
lea ecx, [esi + 0A0h]
call near ptr sub_5e95b0
add esi, 014h
dec ebx
jne short loc_5f7360
mov eax, dword ptr [edi + 8]
mov ecx, dword ptr [edi + 4]
xor esi, esi
cmp eax, ecx
jne short loc_5f73ab
cmp eax, esi
je short loc_5f73a6
mov edx, dword ptr [eax]
push 1
mov ecx, eax
call dword ptr [edx]
loc_5f73a6:
mov dword ptr [edi + 4], esi
jmp short loc_5f73c5
loc_5f73ab:
cmp ecx, esi
je short loc_5f73b5
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5f73b5:
mov ecx, dword ptr [edi + 8]
cmp ecx, esi
mov dword ptr [edi + 4], esi
je short loc_5f73c5
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5f73c5:
mov ecx, dword ptr [edi + 0290h]
cmp ecx, esi
mov dword ptr [edi + 8], esi
je short loc_5f73d8
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_5f73d8:
mov ecx, dword ptr [edi + 0294h]
cmp ecx, esi
mov dword ptr [edi + 0290h], esi
je short loc_5f73ee
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5f73ee:
or eax, 0FFFFFFFFh
mov dword ptr [edi + 0294h], esi
mov dword ptr [edi + 0298h], eax
mov dword ptr [edi + 029Ch], eax
pop edi
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
