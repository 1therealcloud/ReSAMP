.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3d6d:near
extern sub_7b488c:near
public sub_7b4bba
public loc_7b4c30
.text segment byte public use32 'CODE'
sub_7b4bba:
push ebp
mov ebp, esp
sub esp, 010h
push esi
push edi
mov esi, ecx
mov ecx, dword ptr [esi + 098h]
mov eax, dword ptr [esi]
xor edi, edi
push edi
push edi
push dword ptr [ecx + 0Ch]
lea ecx, [ebp - 010h]
push ecx
push dword ptr [esi + 094h]
mov ecx, esi
call dword ptr [eax + 06Ch]
cmp eax, edi
jl short loc_7b4c30
mov eax, dword ptr [esi + 098h]
push edi
push edi
push dword ptr [eax + 4]
mov ecx, esi
push dword ptr [eax + 0Ch]
push dword ptr [eax + 8]
lea eax, [ebp - 010h]
push eax
push 7
call near ptr sub_7b488c
cmp eax, edi
jl short loc_7b4c30
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax + 0Ch]
push edi
push edi
push edi
push ecx
push edi
push dword ptr [eax + 8]
lea edx, [ebp - 010h]
push edx
push ecx
push dword ptr [eax + 010h]
mov ecx, esi
push 5
call near ptr sub_7b3d6d
cmp eax, edi
jl short loc_7b4c30
xor eax, eax
loc_7b4c30:
pop edi
pop esi
leave
ret
.text ends
end
