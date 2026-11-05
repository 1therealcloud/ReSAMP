.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7a3b7b
public loc_7a3c3a
public loc_7a3c56
public loc_7a3c5b
.text segment byte public use32 'CODE'
sub_7a3b7b:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
push edi
mov edi, dword ptr [eax]
mov eax, dword ptr [esi + 030h]
and edi, 0FFFFFFh
and eax, 0FFFFh
cmp eax, 0104h
mov dword ptr [ebp - 8], edi
push 042h
jne near ptr loc_7a3c5b
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7a3c56
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
push 0
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [esi + 098h]
mov ecx, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 05Ch]
test eax, eax
jl short loc_7a3c56
mov eax, dword ptr [esi]
mov ebx, 0F0000h
push ebx
push dword ptr [ebp - 4]
mov ecx, esi
call dword ptr [eax + 054h]
test eax, eax
jl short loc_7a3c56
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [esi + 014h]
lea ecx, [ebp - 0Ch]
push ecx
lea edi, [eax + edi*4]
mov eax, dword ptr [esi]
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [edi]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl short loc_7a3c56
mov eax, dword ptr [esi]
lea ecx, [ebp - 010h]
push ecx
push ebx
push dword ptr [ebp - 8]
mov ecx, esi
push edi
call dword ptr [eax + 068h]
test eax, eax
jl short loc_7a3c56
push dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi]
push dword ptr [ebp - 010h]
mov ecx, esi
push dword ptr [ebp - 4]
call dword ptr [eax + 058h]
loc_7a3c3a:
test eax, eax
jl short loc_7a3c56
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7a3c56
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7a3c56
xor eax, eax
loc_7a3c56:
pop edi
pop esi
pop ebx
leave
ret
loc_7a3c5b:
call near ptr sub_7b3be1
test eax, eax
jl short loc_7a3c56
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
push 0
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [esi + 098h]
mov ecx, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 05Ch]
test eax, eax
jl short loc_7a3c56
mov eax, dword ptr [esi]
push 0F0000h
push dword ptr [ebp - 4]
mov ecx, esi
call dword ptr [eax + 054h]
jmp short loc_7a3c3a
.text ends
end
