.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7b4298
public loc_7b4380
.text segment byte public use32 'CODE'
sub_7b4298:
push ebp
mov ebp, esp
sub esp, 014h
push esi
push 1
mov esi, ecx
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7b4380
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 0Ch]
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
jl near ptr loc_7b4380
push dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi + 098h]
mov edx, dword ptr [esi]
lea ecx, [ebp - 8]
push ecx
push dword ptr [eax + 0Ch]
mov ecx, esi
push dword ptr [eax + 010h]
call dword ptr [edx + 060h]
test eax, eax
jl near ptr loc_7b4380
push dword ptr [ebp - 8]
mov eax, dword ptr [esi]
push dword ptr [ebp - 4]
mov ecx, esi
call dword ptr [eax + 054h]
test eax, eax
jl short loc_7b4380
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 010h]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [esi + 098h]
mov ecx, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl short loc_7b4380
mov eax, dword ptr [esi + 098h]
mov edx, dword ptr [esi]
lea ecx, [ebp - 014h]
push ecx
push dword ptr [ebp - 8]
mov ecx, esi
push dword ptr [eax + 0Ch]
push dword ptr [eax + 8]
call dword ptr [edx + 068h]
test eax, eax
jl short loc_7b4380
push dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 014h]
mov eax, dword ptr [esi]
or ecx, 01000000h
push ecx
push dword ptr [ebp - 4]
mov ecx, esi
call dword ptr [eax + 058h]
test eax, eax
jl short loc_7b4380
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7b4380
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7b4380
xor eax, eax
loc_7b4380:
pop esi
leave
ret
.text ends
end
