.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErrorU:byte
extern sub_79227b:near
public sub_79280e
public loc_79281d
public loc_792836
public loc_79283a
public loc_79283e
public loc_792867
public loc_79286c
public loc_792875
public loc_792885
public loc_792888
public loc_79288f
public loc_792891
.text segment byte public use32 'CODE'
sub_79280e:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
push edi
xor edi, edi
test esi, esi
mov ebx, ecx
je short loc_79283a
loc_79281d:
cmp dword ptr [esi + 4], 1
jne short loc_792836
push dword ptr [esi + 8]
mov ecx, ebx
call near ptr sub_79280e
mov esi, dword ptr [esi + 0Ch]
add edi, eax
test esi, esi
jne short loc_79281d
loc_792836:
test esi, esi
jne short loc_79283e
loc_79283a:
mov eax, edi
jmp short loc_792891
loc_79283e:
mov eax, dword ptr [esi + 4]
sub eax, 5
je short loc_792885
dec eax
dec eax
je short loc_792875
dec eax
je short loc_79286c
dec eax
dec eax
je short loc_792867
push offset aInternalErrorU
push 0
push 0
push ebx
call near ptr sub_79227b
add esp, 010h
xor eax, eax
jmp short loc_792891
loc_792867:
push dword ptr [esi + 020h]
jmp short loc_792888
loc_79286c:
mov eax, dword ptr [esi + 01Ch]
imul eax, dword ptr [esi + 018h]
jmp short loc_79288f
loc_792875:
push dword ptr [esi + 010h]
mov ecx, ebx
call near ptr sub_79280e
imul eax, dword ptr [esi + 014h]
jmp short loc_79288f
loc_792885:
push dword ptr [esi + 018h]
loc_792888:
mov ecx, ebx
call near ptr sub_79280e
loc_79288f:
add eax, edi
loc_792891:
pop edi
pop esi
pop ebx
ret 4
.text ends
end
