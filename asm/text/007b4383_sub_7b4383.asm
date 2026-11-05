.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7b4383
public loc_7b4418
public loc_7b4490
.text segment byte public use32 'CODE'
sub_7b4383:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov ebx, dword ptr [eax]
mov eax, dword ptr [esi]
push edi
push 012h
and ebx, 0FFFFFFh
call dword ptr [eax + 04Ch]
push eax
mov ecx, esi
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7b4490
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 014h]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [esi + 098h]
mov ecx, dword ptr [ecx + 010h]
mov ecx, dword ptr [ecx]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 05Ch]
test eax, eax
jl near ptr loc_7b4490
push dword ptr [ebp - 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 010h]
push ecx
mov ecx, dword ptr [esi + 098h]
push ebx
push dword ptr [ecx + 010h]
mov ecx, esi
call dword ptr [eax + 060h]
test eax, eax
jl near ptr loc_7b4490
push dword ptr [ebp - 010h]
mov eax, dword ptr [esi]
push dword ptr [ebp - 4]
mov ecx, esi
call dword ptr [eax + 054h]
test eax, eax
jl near ptr loc_7b4490
and dword ptr [ebp - 0Ch], 0
and dword ptr [ebp - 8], 0
loc_7b4418:
mov eax, dword ptr [esi + 098h]
mov edi, dword ptr [eax + 8]
add edi, dword ptr [ebp - 8]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 018h]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [edi]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl short loc_7b4490
mov eax, dword ptr [esi]
lea ecx, [ebp - 01Ch]
push ecx
push dword ptr [ebp - 010h]
mov ecx, esi
push ebx
push edi
call dword ptr [eax + 068h]
test eax, eax
jl short loc_7b4490
push dword ptr [ebp - 018h]
mov eax, dword ptr [esi]
push dword ptr [ebp - 01Ch]
mov ecx, esi
push dword ptr [ebp - 4]
call dword ptr [eax + 058h]
test eax, eax
jl short loc_7b4490
inc dword ptr [ebp - 0Ch]
mov eax, ebx
shl eax, 2
add dword ptr [ebp - 8], eax
cmp dword ptr [ebp - 0Ch], 3
jb short loc_7b4418
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7b4490
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7b4490
xor eax, eax
loc_7b4490:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
