.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7affb1:near
extern sub_7b3be1:near
public sub_7b4668
public loc_7b46aa
public loc_7b46ae
public loc_7b46b2
public loc_7b46b6
public loc_7b46b8
public loc_7b46bb
public loc_7b46be
public loc_7b4814
.text segment byte public use32 'CODE'
sub_7b4668:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax]
mov ebx, eax
and ebx, 0FFFFFFh
cmp eax, 0F7000003h
push edi
je short loc_7b46b6
cmp eax, 0F8000003h
je short loc_7b46b2
cmp eax, 0F8000004h
je short loc_7b46ae
cmp eax, 0F9000003h
je short loc_7b46aa
cmp eax, 0F9000004h
jne short loc_7b46bb
push 014h
jmp short loc_7b46b8
loc_7b46aa:
push 016h
jmp short loc_7b46b8
loc_7b46ae:
push 015h
jmp short loc_7b46b8
loc_7b46b2:
push 017h
jmp short loc_7b46b8
loc_7b46b6:
push 018h
loc_7b46b8:
pop eax
jmp short loc_7b46be
loc_7b46bb:
mov eax, dword ptr [ebp - 014h]
loc_7b46be:
push eax
mov ecx, esi
call near ptr sub_7b3be1
test eax, eax
jl near ptr loc_7b4814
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
jl near ptr loc_7b4814
push dword ptr [ebp - 014h]
mov eax, dword ptr [esi + 098h]
mov edx, dword ptr [esi]
lea ecx, [ebp - 8]
push ecx
push dword ptr [eax + 0Ch]
mov ecx, esi
push dword ptr [eax + 010h]
call dword ptr [edx + 060h]
test eax, eax
jl near ptr loc_7b4814
push dword ptr [ebp - 8]
mov eax, dword ptr [esi]
push dword ptr [ebp - 4]
mov ecx, esi
call dword ptr [eax + 054h]
test eax, eax
jl near ptr loc_7b4814
mov edx, dword ptr [esi + 014h]
xor eax, eax
cmp ebx, 3
setne al
lea ecx, [ebp - 0Ch]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [esi + 098h]
dec eax
and eax, 0FFF80000h
add eax, 0F0000h
mov dword ptr [ebp - 8], eax
mov ecx, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx]
push dword ptr [edx + ecx*4]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl near ptr loc_7b4814
mov eax, dword ptr [esi]
lea ecx, [ebp - 010h]
push ecx
push dword ptr [ebp - 8]
mov ecx, dword ptr [esi + 098h]
push ebx
push dword ptr [ecx + 8]
mov ecx, esi
call dword ptr [eax + 068h]
test eax, eax
jl near ptr loc_7b4814
push dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi]
push dword ptr [ebp - 010h]
mov ecx, esi
push dword ptr [ebp - 4]
call dword ptr [eax + 058h]
test eax, eax
jl short loc_7b4814
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esi]
lea ecx, [ebp - 0Ch]
push ecx
lea ecx, [ebp - 4]
push ecx
mov ecx, dword ptr [esi + 098h]
mov ecx, dword ptr [ecx + 8]
mov edi, ebx
shl edi, 2
mov ecx, dword ptr [edi + ecx*1]
push dword ptr [edx + ecx*4]
mov ecx, esi
call dword ptr [eax + 064h]
test eax, eax
jl short loc_7b4814
mov eax, dword ptr [esi]
lea ecx, [ebp - 010h]
push ecx
push dword ptr [ebp - 8]
mov ecx, dword ptr [esi + 098h]
mov ecx, dword ptr [ecx + 8]
add ecx, edi
push ebx
push ecx
mov ecx, esi
call dword ptr [eax + 068h]
test eax, eax
jl short loc_7b4814
push dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi]
push dword ptr [ebp - 010h]
mov ecx, esi
push dword ptr [ebp - 4]
call dword ptr [eax + 058h]
test eax, eax
jl short loc_7b4814
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 050h]
test eax, eax
jl short loc_7b4814
mov ecx, esi
call near ptr sub_7affb1
test eax, eax
jl short loc_7b4814
xor eax, eax
loc_7b4814:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
