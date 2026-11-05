.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5ec5b0:near
public sub_5ec740
public loc_5ec75a
public loc_5ec762
public loc_5ec768
public loc_5ec77e
public loc_5ec782
public loc_5ec78a
public loc_5ec7a1
public loc_5ec7a9
public loc_5ec7b4
public loc_5ec7bc
public loc_5ec7d0
public loc_5ec7ef
public loc_5ec7f8
public loc_5ec804
public loc_5ec808
public loc_5ec811
.text segment byte public use32 'CODE'
sub_5ec740:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
test edi, edi
je short loc_5ec782
mov ebx, dword ptr [esp + 018h]
mov ecx, dword ptr [ebx + 4]
test ecx, ecx
jne short loc_5ec75a
xor eax, eax
jmp short loc_5ec762
loc_5ec75a:
mov eax, dword ptr [ebx + 8]
sub eax, ecx
sar eax, 2
loc_5ec762:
xor edx, edx
test eax, eax
jle short loc_5ec782
loc_5ec768:
mov esi, dword ptr [ecx]
cmp esi, edi
je short loc_5ec77e
inc edx
add ecx, 4
cmp edx, eax
jl short loc_5ec768
xor al, al
pop edi
pop esi
pop ebx
ret 0Ch
loc_5ec77e:
test esi, esi
jne short loc_5ec78a
loc_5ec782:
xor al, al
pop edi
pop esi
pop ebx
ret 0Ch
loc_5ec78a:
mov eax, dword ptr [esp + 010h]
push eax
mov ecx, esi
call near ptr sub_5ec5b0
mov eax, dword ptr [esi + 020h]
test eax, eax
jne short loc_5ec7a1
xor ecx, ecx
jmp short loc_5ec7a9
loc_5ec7a1:
mov ecx, dword ptr [esi + 024h]
sub ecx, eax
sar ecx, 2
loc_5ec7a9:
mov edx, dword ptr [esi + 010h]
test edx, edx
jne short loc_5ec7b4
xor eax, eax
jmp short loc_5ec7bc
loc_5ec7b4:
mov eax, dword ptr [esi + 014h]
sub eax, edx
sar eax, 2
loc_5ec7bc:
add eax, ecx
test eax, eax
jne short loc_5ec811
mov ecx, dword ptr [ebx + 4]
mov edx, dword ptr [ebx + 8]
cmp ecx, edx
je short loc_5ec808
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5ec7d0:
cmp dword ptr [ecx], esi
je short loc_5ec7ef
mov eax, dword ptr [ebx + 8]
add ecx, 4
cmp ecx, eax
jne short loc_5ec7d0
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx + 4]
mov al, 1
pop edi
pop esi
pop ebx
ret 0Ch
loc_5ec7ef:
lea eax, [ecx + 4]
cmp eax, edx
je short loc_5ec804
sub ecx, eax
loc_5ec7f8:
mov edi, dword ptr [eax]
mov dword ptr [ecx + eax*1], edi
add eax, 4
cmp eax, edx
jne short loc_5ec7f8
loc_5ec804:
add dword ptr [ebx + 8], -4
loc_5ec808:
mov edx, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [edx + 4]
loc_5ec811:
pop edi
pop esi
mov al, 1
pop ebx
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
