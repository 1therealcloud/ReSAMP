.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErr_23:byte
extern sub_7899a1:near
extern sub_7b3d6d:near
extern sub_7b4819:near
public sub_7b488c
public loc_7b48c4
public loc_7b48e8
public loc_7b492a
public loc_7b4933
public loc_7b4936
public loc_7b4955
public loc_7b4968
public loc_7b4970
public loc_7b497c
public loc_7b497f
public loc_7b4988
public loc_7b49b4
public loc_7b49bb
public loc_7b49e1
public loc_7b49ff
public loc_7b4a02
public loc_7b4a36
public loc_7b4a5b
public loc_7b4a5d
public loc_7b4a5e
.text segment byte public use32 'CODE'
sub_7b488c:
push ebp
mov ebp, esp
sub esp, 020h
mov eax, dword ptr [ebp + 018h]
cmp dword ptr [ebp + 014h], eax
push ebx
mov ebx, dword ptr [ebp + 010h]
push edi
mov edi, ecx
jbe short loc_7b48c4
cmp eax, 1
jne short loc_7b48c4
mov ecx, dword ptr [edi + 098h]
mov ecx, dword ptr [ecx + 8]
mov ecx, dword ptr [ecx]
cmp ecx, dword ptr [ebx]
jne short loc_7b48c4
push dword ptr [ebp + 8]
mov ecx, edi
call near ptr sub_7b4819
jmp near ptr loc_7b4a5e
loc_7b48c4:
cmp eax, dword ptr [ebp + 014h]
je short loc_7b48e8
push offset aInternalErr_23
push 012D3h
push 0
push edi
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp near ptr loc_7b4a5e
loc_7b48e8:
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx]
mov ecx, dword ptr [eax + ecx*4]
mov edx, dword ptr [ebx]
mov edx, dword ptr [eax + edx*4]
push esi
mov esi, dword ptr [ecx]
cmp esi, dword ptr [edx]
jne short loc_7b492a
mov ecx, dword ptr [ecx + 8]
cmp ecx, dword ptr [edx + 8]
jne short loc_7b492a
test byte ptr [edi + 034h], 8
mov dword ptr [ebp - 8], 1
jne short loc_7b4988
xor esi, esi
cmp esi, dword ptr [ebp + 014h]
mov dword ptr [ebp - 4], esi
jae short loc_7b497f
mov edx, dword ptr [ebp + 0Ch]
sub edx, ebx
mov ecx, ebx
mov dword ptr [ebp - 8], edx
jmp short loc_7b4936
loc_7b492a:
and dword ptr [ebp - 8], 0
jmp near ptr loc_7b49b4
loc_7b4933:
mov edx, dword ptr [ebp - 8]
loc_7b4936:
and dword ptr [ebp + 018h], 0
test esi, esi
jbe short loc_7b4970
mov edx, dword ptr [edx + ecx*1]
mov esi, dword ptr [ecx]
mov esi, dword ptr [eax + esi*4]
mov edx, dword ptr [eax + edx*4]
mov esi, dword ptr [esi + 0Ch]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 0Ch], edx
loc_7b4955:
mov edx, dword ptr [ebp - 0Ch]
cmp dword ptr [ebp - 010h], edx
je short loc_7b4968
inc dword ptr [ebp + 018h]
mov edx, dword ptr [ebp + 018h]
cmp edx, dword ptr [ebp - 4]
jb short loc_7b4955
loc_7b4968:
mov esi, dword ptr [ebp - 4]
cmp dword ptr [ebp + 018h], esi
jb short loc_7b497c
loc_7b4970:
inc esi
add ecx, 4
cmp esi, dword ptr [ebp + 014h]
mov dword ptr [ebp - 4], esi
jb short loc_7b4933
loc_7b497c:
cmp esi, dword ptr [ebp + 014h]
loc_7b497f:
sbb eax, eax
neg eax
mov dword ptr [ebp - 8], eax
je short loc_7b49b4
loc_7b4988:
mov eax, dword ptr [edi]
push 0
push 0
push dword ptr [ebp + 014h]
lea ecx, [ebp - 020h]
push ecx
push dword ptr [edi + 094h]
mov ecx, edi
call dword ptr [eax + 06Ch]
test eax, eax
jl near ptr loc_7b4a5d
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [ebp - 0Ch], eax
lea eax, [ebp - 020h]
mov dword ptr [ebp + 0Ch], eax
loc_7b49b4:
xor esi, esi
cmp dword ptr [ebp + 014h], esi
jbe short loc_7b4a36
loc_7b49bb:
lea edx, [esi + 1]
cmp edx, dword ptr [ebp + 014h]
mov dword ptr [ebp + 018h], 1
jae short loc_7b4a02
mov eax, dword ptr [edi + 014h]
lea ecx, [ebx + esi*4]
mov ebx, dword ptr [ecx]
mov ebx, dword ptr [eax + ebx*4]
mov ebx, dword ptr [ebx + 0Ch]
mov dword ptr [ebp - 010h], ebx
mov dword ptr [ebp - 4], edx
add ecx, 4
loc_7b49e1:
mov edx, dword ptr [ecx]
mov edx, dword ptr [eax + edx*4]
mov ebx, dword ptr [ebp - 010h]
cmp dword ptr [edx + 0Ch], ebx
jne short loc_7b49ff
inc dword ptr [ebp + 018h]
inc dword ptr [ebp - 4]
mov edx, dword ptr [ebp - 4]
add ecx, 4
cmp edx, dword ptr [ebp + 014h]
jb short loc_7b49e1
loc_7b49ff:
mov ebx, dword ptr [ebp + 010h]
loc_7b4a02:
push dword ptr [ebp + 01Ch]
lea eax, [ebx + esi*4]
push dword ptr [ebp + 01Ch]
mov ecx, edi
push dword ptr [ebp + 01Ch]
push dword ptr [ebp + 018h]
push 0
push 0
push eax
push dword ptr [ebp + 018h]
mov eax, dword ptr [ebp + 0Ch]
lea eax, [eax + esi*4]
push eax
push dword ptr [ebp + 8]
call near ptr sub_7b3d6d
test eax, eax
jl short loc_7b4a5d
add esi, dword ptr [ebp + 018h]
cmp esi, dword ptr [ebp + 014h]
jb short loc_7b49bb
loc_7b4a36:
xor eax, eax
cmp dword ptr [ebp - 8], eax
je short loc_7b4a5b
push eax
push eax
push eax
push dword ptr [ebp + 014h]
mov ecx, edi
push eax
push eax
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 014h]
push dword ptr [ebp - 0Ch]
push 1
call near ptr sub_7b3d6d
test eax, eax
jl short loc_7b4a5d
loc_7b4a5b:
xor eax, eax
loc_7b4a5d:
pop esi
loc_7b4a5e:
pop edi
pop ebx
leave
ret 01Ch
.text ends
end
