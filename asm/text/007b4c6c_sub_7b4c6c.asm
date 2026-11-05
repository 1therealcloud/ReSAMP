.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3d6d:near
extern sub_7b4819:near
public sub_7b4c6c
public loc_7b4cf9
public loc_7b4cfd
public loc_7b4d01
public loc_7b4d03
public loc_7b4d0a
.text segment byte public use32 'CODE'
sub_7b4c6c:
push ebp
mov ebp, esp
push ecx
push ecx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax]
and eax, 0FFFFFFh
dec eax
push edi
je short loc_7b4d01
dec eax
dec eax
je short loc_7b4cfd
dec eax
je short loc_7b4cf9
mov eax, dword ptr [esi]
xor edi, edi
push edi
push edi
push 2
lea ecx, [ebp - 8]
push ecx
push dword ptr [esi + 094h]
mov ecx, esi
call dword ptr [eax + 06Ch]
cmp eax, edi
jl short loc_7b4d0a
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 8]
push edi
push edi
push edi
push 2
push edi
lea ecx, [eax + 8]
push ecx
push eax
push 2
lea eax, [ebp - 8]
push eax
push 5
mov ecx, esi
call near ptr sub_7b3d6d
cmp eax, edi
jl short loc_7b4d0a
mov eax, dword ptr [esi + 098h]
push edi
push edi
push edi
push 1
push edi
lea ecx, [ebp - 4]
push ecx
lea ecx, [ebp - 8]
push ecx
push dword ptr [eax + 0Ch]
mov ecx, esi
push dword ptr [eax + 010h]
push 2
call near ptr sub_7b3d6d
cmp eax, edi
jl short loc_7b4d0a
xor eax, eax
jmp short loc_7b4d0a
loc_7b4cf9:
push 9
jmp short loc_7b4d03
loc_7b4cfd:
push 8
jmp short loc_7b4d03
loc_7b4d01:
push 5
loc_7b4d03:
mov ecx, esi
call near ptr sub_7b4819
loc_7b4d0a:
pop edi
pop esi
leave
ret
.text ends
end
