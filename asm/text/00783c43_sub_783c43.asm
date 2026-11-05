.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_783c43
public loc_783c53
public loc_783c7c
public loc_783c80
public loc_783c8a
public loc_783ca8
public loc_783cb6
public loc_783cdf
public loc_783ce8
public loc_783cec
public loc_783cf1
.text segment byte public use32 'CODE'
sub_783c43:
push ebp
mov ebp, esp
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 010h]
test edi, edi
jne short loc_783c53
lea edi, [ebp + 8]
loc_783c53:
mov esi, dword ptr [ebp + 8]
mov eax, dword ptr [esi + 4]
cmp eax, 8
jne short loc_783c8a
mov eax, dword ptr [esi + 010h]
xor ecx, ecx
inc ecx
cmp eax, ecx
je short loc_783c80
test eax, eax
je short loc_783c80
cmp eax, 2
jne short loc_783cec
mov eax, dword ptr [esi + 01Ch]
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [ecx], eax
mov eax, dword ptr [esi + 018h]
loc_783c7c:
mov dword ptr [edi], eax
jmp short loc_783ce8
loc_783c80:
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [eax], ecx
mov eax, dword ptr [esi + 01Ch]
jmp short loc_783c7c
loc_783c8a:
cmp eax, 7
jne short loc_783ca8
push edi
mov edi, dword ptr [ebp + 0Ch]
push edi
push dword ptr [esi + 010h]
call near ptr sub_783c43
test eax, eax
jl short loc_783cf1
mov eax, dword ptr [esi + 014h]
imul eax, dword ptr [edi]
jmp short loc_783c7c
loc_783ca8:
cmp eax, 1
jne short loc_783cec
mov ebx, dword ptr [ebp + 0Ch]
and dword ptr [ebx], 0
and dword ptr [edi], 0
loc_783cb6:
mov eax, dword ptr [esi + 8]
mov eax, dword ptr [eax + 018h]
lea ecx, [ebp + 0Ch]
push ecx
lea ecx, [ebp + 010h]
push ecx
push dword ptr [eax + 020h]
call near ptr sub_783c43
test eax, eax
jl short loc_783cf1
mov eax, dword ptr [ebp + 010h]
add dword ptr [ebx], eax
mov eax, dword ptr [edi]
cmp dword ptr [ebp + 0Ch], eax
jbe short loc_783cdf
mov eax, dword ptr [ebp + 0Ch]
loc_783cdf:
mov dword ptr [edi], eax
mov esi, dword ptr [esi + 0Ch]
test esi, esi
jne short loc_783cb6
loc_783ce8:
xor eax, eax
jmp short loc_783cf1
loc_783cec:
mov eax, 080004005h
loc_783cf1:
pop edi
pop esi
pop ebx
pop ebp
ret 0Ch
.text ends
end
