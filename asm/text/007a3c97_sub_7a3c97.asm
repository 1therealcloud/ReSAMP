.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7a3c97
public loc_7a3d70
public loc_7a3d8c
public loc_7a3d91
.text segment byte public use32 'CODE'
sub_7a3c97:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov ebx, dword ptr [eax]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [esi + 014h]
push edi
mov edi, dword ptr [ecx + eax*4]
mov eax, dword ptr [esi + 030h]
and eax, 0FFFFh
and ebx, 0FFFFFFh
cmp eax, 0104h
mov ecx, esi
push 040h
jne near ptr loc_7a3d91
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7a3d8c
mov eax, dword ptr [esi]
lea ecx, [ebp - 8]
push ecx
lea ecx, [ebp - 4]
push ecx
push edi
mov ecx, esi
call dword ptr [eax + 05Ch]
test eax, eax
jl near ptr loc_7a3d8c
push dword ptr [ebp - 8]
mov eax, dword ptr [esi]
lea ecx, [ebp - 0Ch]
push ecx
mov ecx, dword ptr [esi + 098h]
push ebx
push dword ptr [ecx + 010h]
mov ecx, esi
call dword ptr [eax + 060h]
test eax, eax
jl short loc_7a3d8c
mov eax, dword ptr [esi]
push 070000h
push dword ptr [ebp - 4]
mov ecx, esi
call dword ptr [eax + 054h]
test eax, eax
jl short loc_7a3d8c
mov eax, dword ptr [esi + 098h]
mov edi, dword ptr [eax + 8]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 010h]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [edi]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl short loc_7a3d8c
mov eax, dword ptr [esi]
lea ecx, [ebp - 014h]
push ecx
push dword ptr [ebp - 0Ch]
mov ecx, esi
push ebx
push edi
call dword ptr [eax + 068h]
test eax, eax
jl short loc_7a3d8c
push dword ptr [ebp - 010h]
mov eax, dword ptr [esi]
push 0E40000h
push dword ptr [ebp - 4]
mov ecx, esi
call dword ptr [eax + 058h]
loc_7a3d70:
test eax, eax
jl short loc_7a3d8c
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7a3d8c
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7a3d8c
xor eax, eax
loc_7a3d8c:
pop edi
pop esi
pop ebx
leave
ret
loc_7a3d91:
call near ptr sub_7b3be1
test eax, eax
jl short loc_7a3d8c
mov eax, dword ptr [esi]
lea ecx, [ebp - 8]
push ecx
lea ecx, [ebp - 4]
push ecx
push edi
mov ecx, esi
call dword ptr [eax + 05Ch]
test eax, eax
jl short loc_7a3d8c
push dword ptr [ebp - 8]
mov eax, dword ptr [esi]
lea ecx, [ebp - 0Ch]
push ecx
mov ecx, dword ptr [esi + 098h]
push ebx
push dword ptr [ecx + 010h]
mov ecx, esi
call dword ptr [eax + 060h]
test eax, eax
jl short loc_7a3d8c
mov eax, dword ptr [esi]
push 0F0000h
push dword ptr [ebp - 4]
mov ecx, esi
call dword ptr [eax + 054h]
jmp short loc_7a3d70
.text ends
end
