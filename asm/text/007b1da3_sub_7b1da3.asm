.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bd1:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
extern sub_7aeeca:near
public sub_7b1da3
public loc_7b1e2b
public loc_7b1e45
public loc_7b1e4c
public loc_7b1e5a
public loc_7b1e6a
public loc_7b1e6f
public loc_7b1ed6
public loc_7b1ef0
public loc_7b1ef9
public loc_7b1efc
.text segment byte public use32 'CODE'
sub_7b1da3:
push ebp
mov ebp, esp
sub esp, 018h
push ebx
and dword ptr [ebp - 010h], 0
push esi
push edi
mov edi, ecx
mov ebx, dword ptr [edi + 098h]
mov esi, dword ptr [ebx]
mov eax, 0FFFFFFh
and esi, eax
push 1
mov ecx, esi
and ecx, eax
push 2
mov dword ptr [ebp - 4], ecx
or byte ptr [ebp - 1], 012h
lea eax, [ebp - 014h]
push eax
push ebx
push dword ptr [ebp - 4]
mov dword ptr [ebp - 0Ch], ecx
mov ecx, edi
mov dword ptr [ebp - 018h], edi
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 8], eax
jne short loc_7b1e2b
push 1
push 2
push eax
mov eax, dword ptr [ebp - 0Ch]
push ebx
or eax, 011000000h
push eax
mov ecx, edi
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 010h], eax
je near ptr loc_7b1ef9
push 1
push 2
lea ecx, [ebp - 014h]
push ecx
push eax
push dword ptr [ebp - 4]
mov ecx, edi
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 8], eax
je near ptr loc_7b1ef9
loc_7b1e2b:
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7b1e45
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
mov dword ptr [ebp - 4], edi
jmp short loc_7b1e4c
loc_7b1e45:
and dword ptr [ebp - 4], 0
mov edi, dword ptr [ebp - 4]
loc_7b1e4c:
test edi, edi
jne short loc_7b1e5a
mov eax, 08007000Eh
jmp near ptr loc_7b1efc
loc_7b1e5a:
cmp dword ptr [ebp - 010h], 0
mov eax, dword ptr [ebp - 0Ch]
je short loc_7b1e6a
or eax, 0F4000000h
jmp short loc_7b1e6f
loc_7b1e6a:
or eax, 0F3000000h
loc_7b1e6f:
push 0
push esi
push esi
push eax
mov ecx, edi
call near ptr sub_785202
test eax, eax
jl short loc_7b1efc
push dword ptr [ebp - 8]
mov ecx, edi
call near ptr sub_7854e4
test eax, eax
jl short loc_7b1efc
mov edx, dword ptr [ebp - 8]
mov edi, dword ptr [edi + 010h]
mov eax, esi
mov esi, dword ptr [edx + 010h]
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov esi, dword ptr [ebx + 8]
mov ecx, eax
mov eax, dword ptr [ebp - 4]
mov edi, dword ptr [eax + 8]
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov ecx, dword ptr [ebp - 8]
xor eax, eax
mov dword ptr [ebx], eax
mov dword ptr [ecx], eax
mov ecx, dword ptr [ebp - 010h]
cmp ecx, eax
je short loc_7b1ed6
mov dword ptr [ecx], eax
loc_7b1ed6:
mov esi, dword ptr [ebp - 014h]
mov edi, dword ptr [ebp - 018h]
mov ecx, dword ptr [edi + 018h]
shl esi, 2
mov ecx, dword ptr [esi + ecx*1]
cmp ecx, eax
je short loc_7b1ef0
push 1
call near ptr sub_784bd1
loc_7b1ef0:
mov eax, dword ptr [edi + 018h]
mov ecx, dword ptr [ebp - 4]
mov dword ptr [esi + eax*1], ecx
loc_7b1ef9:
xor eax, eax
inc eax
loc_7b1efc:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
