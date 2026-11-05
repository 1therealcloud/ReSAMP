.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7b3d6d
public loc_7b3df1
public loc_7b3dff
public loc_7b3e0d
public loc_7b3e21
public loc_7b3e28
public loc_7b3e84
public loc_7b3edc
public loc_7b3f2c
public loc_7b3f44
public loc_7b3f45
.text segment byte public use32 'CODE'
sub_7b3d6d:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push esi
push dword ptr [ebp + 8]
mov esi, ecx
mov eax, dword ptr [esi]
call dword ptr [eax + 04Ch]
mov ebx, eax
push ebx
mov ecx, esi
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7b3f45
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
push edi
mov edi, dword ptr [ebp + 0Ch]
lea ecx, [ebp - 010h]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [edi]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 05Ch]
test eax, eax
jl near ptr loc_7b3f44
push dword ptr [ebp - 010h]
mov eax, dword ptr [esi]
lea ecx, [ebp + 8]
push ecx
push dword ptr [ebp + 010h]
mov ecx, esi
push edi
call dword ptr [eax + 060h]
test eax, eax
jl near ptr loc_7b3f44
push dword ptr [ebp + 8]
mov eax, dword ptr [esi]
push dword ptr [ebp - 4]
mov ecx, esi
call dword ptr [eax + 054h]
test eax, eax
jl near ptr loc_7b3f44
cmp ebx, 8
jne short loc_7b3df1
mov dword ptr [ebp + 8], 070000h
jmp short loc_7b3e28
loc_7b3df1:
cmp ebx, 9
jne short loc_7b3dff
mov dword ptr [ebp + 8], 0F0000h
jmp short loc_7b3e28
loc_7b3dff:
cmp ebx, 05Ah
jne short loc_7b3e0d
mov dword ptr [ebp + 8], 030000h
jmp short loc_7b3e28
loc_7b3e0d:
cmp ebx, 6
je short loc_7b3e21
cmp ebx, 0Eh
je short loc_7b3e21
cmp ebx, 0Fh
je short loc_7b3e21
cmp ebx, 7
jne short loc_7b3e28
loc_7b3e21:
mov dword ptr [ebp + 8], 010000h
loc_7b3e28:
mov edi, dword ptr [ebp + 014h]
test edi, edi
je short loc_7b3e84
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 8]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [edi]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl near ptr loc_7b3f44
mov eax, dword ptr [esi]
lea ecx, [ebp - 0Ch]
push ecx
push dword ptr [ebp + 8]
mov ecx, esi
push dword ptr [ebp + 020h]
push edi
call dword ptr [eax + 068h]
test eax, eax
jl near ptr loc_7b3f44
push dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 024h]
push dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 058h]
test eax, eax
jl near ptr loc_7b3f44
loc_7b3e84:
mov edi, dword ptr [ebp + 018h]
test edi, edi
je short loc_7b3edc
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 8]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [edi]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl near ptr loc_7b3f44
mov eax, dword ptr [esi]
lea ecx, [ebp - 0Ch]
push ecx
push dword ptr [ebp + 8]
mov ecx, esi
push dword ptr [ebp + 020h]
push edi
call dword ptr [eax + 068h]
test eax, eax
jl near ptr loc_7b3f44
push dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 028h]
push dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 058h]
test eax, eax
jl short loc_7b3f44
loc_7b3edc:
mov edi, dword ptr [ebp + 01Ch]
test edi, edi
je short loc_7b3f2c
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 8]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [edi]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl short loc_7b3f44
mov eax, dword ptr [esi]
lea ecx, [ebp - 0Ch]
push ecx
push dword ptr [ebp + 8]
mov ecx, esi
push dword ptr [ebp + 020h]
push edi
call dword ptr [eax + 068h]
test eax, eax
jl short loc_7b3f44
push dword ptr [ebp - 8]
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 02Ch]
push dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi]
push ecx
mov ecx, esi
call dword ptr [eax + 058h]
test eax, eax
jl short loc_7b3f44
loc_7b3f2c:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7b3f44
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7b3f44
xor eax, eax
loc_7b3f44:
pop edi
loc_7b3f45:
pop esi
pop ebx
leave
ret 028h
.text ends
end
