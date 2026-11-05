.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3d6d:near
public sub_7b4495
public loc_7b44e5
public loc_7b452c
public loc_7b452e
.text segment byte public use32 'CODE'
sub_7b4495:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [esi + 014h]
push edi
mov edi, dword ptr [eax]
mov eax, dword ptr [ecx]
mov eax, dword ptr [edx + eax*4]
mov edx, dword ptr [esi + 060h]
and edi, 0FFFFFFh
xor ebx, ebx
cmp edx, dword ptr [eax]
mov dword ptr [ebp - 4], ecx
je short loc_7b44e5
mov eax, dword ptr [esi]
push ebx
push ebx
push edi
lea ecx, [ebp - 014h]
push ecx
push dword ptr [esi + 094h]
mov ecx, esi
call dword ptr [eax + 06Ch]
cmp eax, ebx
jl short loc_7b452e
lea eax, [ebp - 014h]
mov dword ptr [ebp - 4], eax
mov ecx, eax
loc_7b44e5:
mov eax, dword ptr [esi + 098h]
push ebx
push ebx
push ebx
push edi
push ebx
push ebx
push dword ptr [eax + 8]
push edi
push ecx
push 024h
mov ecx, esi
call near ptr sub_7b3d6d
cmp eax, ebx
jl short loc_7b452e
lea eax, [ebp - 014h]
cmp dword ptr [ebp - 4], eax
jne short loc_7b452c
push ebx
push ebx
push ebx
push edi
push ebx
push ebx
lea eax, [ebp - 014h]
push eax
mov eax, dword ptr [esi + 098h]
push edi
push dword ptr [eax + 010h]
mov ecx, esi
push 1
call near ptr sub_7b3d6d
cmp eax, ebx
jl short loc_7b452e
loc_7b452c:
xor eax, eax
loc_7b452e:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
