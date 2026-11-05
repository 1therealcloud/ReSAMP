.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErr_14:byte
extern sub_7899a1:near
extern sub_7b3d6d:near
public sub_7a396b
public loc_7a3989
public loc_7a39d7
public loc_7a39de
public loc_7a39f9
public loc_7a3a3a
.text segment byte public use32 'CODE'
sub_7a396b:
push ebp
mov ebp, esp
sub esp, 024h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 0Ch]
push edi
mov edi, dword ptr [eax + 010h]
mov dword ptr [ebp - 4], ecx
xor ebx, ebx
xor ecx, ecx
loc_7a3989:
mov edx, dword ptr [eax + 8]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ebp + ecx*1 - 024h], edx
mov edx, dword ptr [eax + 8]
mov edx, dword ptr [edx + 01Ch]
mov dword ptr [ebp + ecx*1 - 014h], edx
add ecx, 4
cmp ecx, 010h
jb short loc_7a3989
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [edi]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [ecx]
cmp edx, dword ptr [esi + 05Ch]
jne short loc_7a39f9
cmp dword ptr [ecx + 050h], 1
je short loc_7a39d7
push offset aInternalErr_14
push 012CDh
push dword ptr [eax + 034h]
push esi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_7a3a3a
loc_7a39d7:
mov eax, dword ptr [ebp - 4]
cmp eax, ebx
jbe short loc_7a39f9
loc_7a39de:
dec eax
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [edi]
mov ecx, dword ptr [edx + ecx*4]
mov dword ptr [ecx + 8], ebx
mov edx, dword ptr [esi + 014h]
mov ecx, dword ptr [edi]
mov ecx, dword ptr [edx + ecx*4]
mov edx, dword ptr [esi + 060h]
mov dword ptr [ecx], edx
jne short loc_7a39de
loc_7a39f9:
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 8]
push ebx
push ebx
push ebx
push 2
push ebx
lea ecx, [eax + 010h]
push ecx
push eax
push dword ptr [ebp - 4]
mov ecx, esi
push edi
push 8
call near ptr sub_7b3d6d
cmp eax, ebx
jl short loc_7a3a3a
push ebx
push ebx
push ebx
push dword ptr [ebp - 4]
lea eax, [ebp - 014h]
push edi
push eax
lea eax, [ebp - 024h]
push eax
push dword ptr [ebp - 4]
mov ecx, esi
push edi
push 4
call near ptr sub_7b3d6d
loc_7a3a3a:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
