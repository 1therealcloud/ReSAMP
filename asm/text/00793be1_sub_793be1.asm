.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXGetTargetDescByName@12:near
extern sub_792897:near
public sub_793be1
public loc_793c0c
public loc_793c3d
public loc_793c40
public loc_793c41
public loc_793c47
public loc_793c50
public loc_793c6e
public loc_793c72
public loc_793c77
public loc_793c7b
public loc_793c83
public loc_793caf
public loc_793cb8
public loc_793cc1
public loc_793cca
public loc_793cd1
public loc_793cd7
public loc_793cdf
.text segment byte public use32 'CODE'
sub_793be1:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
mov ebx, dword ptr [ebp + 8]
mov eax, dword ptr [ebx + 01Ch]
mov dword ptr [ebp - 4], ecx
xor ecx, ecx
test eax, eax
sete cl
push edi
mov edi, dword ptr [ebp + 0Ch]
xor edx, edx
test edi, edi
sete dl
cmp edx, ecx
je short loc_793c0c
or eax, 0FFFFFFFFh
jmp short loc_793c41
loc_793c0c:
test edi, edi
push esi
je short loc_793c7b
lea ecx, [ebp - 010h]
push ecx
push 0
push dword ptr [eax + 018h]
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_793c47
lea eax, [ebp - 01Ch]
push eax
push 0
push dword ptr [edi + 018h]
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_793c47
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebp - 018h]
je short loc_793c7b
loc_793c3d:
or eax, 0FFFFFFFFh
loc_793c40:
pop esi
loc_793c41:
pop edi
pop ebx
leave
ret 010h
loc_793c47:
mov eax, dword ptr [ebx + 01Ch]
mov esi, dword ptr [eax + 018h]
mov eax, dword ptr [edi + 018h]
loc_793c50:
mov dl, byte ptr [eax]
mov cl, dl
cmp dl, byte ptr [esi]
jne short loc_793c72
test cl, cl
je short loc_793c6e
mov dl, byte ptr [eax + 1]
mov cl, dl
cmp dl, byte ptr [esi + 1]
jne short loc_793c72
inc eax
inc eax
inc esi
inc esi
test cl, cl
jne short loc_793c50
loc_793c6e:
xor eax, eax
jmp short loc_793c77
loc_793c72:
sbb eax, eax
sbb eax, -1
loc_793c77:
test eax, eax
jne short loc_793c3d
loc_793c7b:
mov edx, dword ptr [ebx + 024h]
mov esi, dword ptr [ebp + 010h]
jmp short loc_793cd1
loc_793c83:
test esi, esi
je short loc_793cd7
mov eax, dword ptr [edx + 8]
mov eax, dword ptr [eax + 018h]
mov ecx, dword ptr [esi + 8]
mov ecx, dword ptr [ecx + 018h]
mov edi, dword ptr [eax + 01Ch]
cmp edi, dword ptr [ecx + 01Ch]
jne short loc_793c3d
push dword ptr [ecx + 020h]
mov ecx, dword ptr [ebp - 4]
push dword ptr [eax + 020h]
call near ptr sub_792897
test eax, eax
je short loc_793c3d
jmp short loc_793cb8
loc_793caf:
mov eax, dword ptr [edx + 8]
cmp dword ptr [eax + 4], 5
je short loc_793cca
loc_793cb8:
mov edx, dword ptr [edx + 0Ch]
test edx, edx
jne short loc_793caf
jmp short loc_793cca
loc_793cc1:
mov eax, dword ptr [esi + 8]
cmp dword ptr [eax + 4], 5
je short loc_793cd1
loc_793cca:
mov esi, dword ptr [esi + 0Ch]
test esi, esi
jne short loc_793cc1
loc_793cd1:
test edx, edx
jne short loc_793c83
jmp short loc_793cdf
loc_793cd7:
test edx, edx
jne near ptr loc_793c3d
loc_793cdf:
test esi, esi
jne near ptr loc_793c3d
xor eax, eax
jmp near ptr loc_793c40
.text ends
end
