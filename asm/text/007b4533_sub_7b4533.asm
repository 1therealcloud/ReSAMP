.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7b4533
public loc_7b45c4
public loc_7b45f3
public loc_7b45f7
public loc_7b4663
.text segment byte public use32 'CODE'
sub_7b4533:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
push edi
mov edi, dword ptr [eax]
mov eax, dword ptr [esi]
push 4
and edi, 0FFFFFFh
call dword ptr [eax + 04Ch]
push eax
mov ecx, esi
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7b4663
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 014h]
push ecx
lea ecx, [ebp - 8]
push ecx
mov ecx, dword ptr [esi + 098h]
mov ecx, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 05Ch]
test eax, eax
jl near ptr loc_7b4663
push dword ptr [ebp - 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 0Ch]
push ecx
mov ecx, dword ptr [esi + 098h]
push edi
push dword ptr [ecx + 010h]
mov ecx, esi
call dword ptr [eax + 060h]
test eax, eax
jl near ptr loc_7b4663
push dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi]
push dword ptr [ebp - 8]
mov ecx, esi
call dword ptr [eax + 054h]
test eax, eax
jl near ptr loc_7b4663
and dword ptr [ebp - 4], 0
loc_7b45c4:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [esi + 098h]
imul ecx, edi
cmp dword ptr [ebp - 4], 1
mov edx, dword ptr [eax + 8]
lea ebx, [edx + ecx*4]
jne short loc_7b45f3
mov eax, dword ptr [eax]
and eax, 0FF000000h
cmp eax, 0F6000000h
jne short loc_7b45f3
mov dword ptr [ebp - 010h], 01000000h
jmp short loc_7b45f7
loc_7b45f3:
and dword ptr [ebp - 010h], 0
loc_7b45f7:
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 018h]
push ecx
lea ecx, [ebp - 8]
push ecx
mov ecx, dword ptr [ebx]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl short loc_7b4663
mov eax, dword ptr [esi]
lea ecx, [ebp - 01Ch]
push ecx
push dword ptr [ebp - 0Ch]
mov ecx, esi
push edi
push ebx
call dword ptr [eax + 068h]
test eax, eax
jl short loc_7b4663
push dword ptr [ebp - 018h]
mov eax, dword ptr [ebp - 010h]
push dword ptr [ebp - 01Ch]
xor eax, dword ptr [ebp - 8]
mov edx, dword ptr [esi]
push eax
mov ecx, esi
call dword ptr [edx + 058h]
test eax, eax
jl short loc_7b4663
inc dword ptr [ebp - 4]
cmp dword ptr [ebp - 4], 3
jb near ptr loc_7b45c4
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7b4663
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7b4663
xor eax, eax
loc_7b4663:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
