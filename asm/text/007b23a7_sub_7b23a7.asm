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
public sub_7b23a7
public loc_7b2432
public loc_7b246a
public loc_7b2471
public loc_7b247f
public loc_7b2495
public loc_7b249d
public loc_7b2547
public loc_7b256d
public loc_7b2577
public loc_7b259a
public loc_7b25a3
public loc_7b25a6
.text segment byte public use32 'CODE'
sub_7b23a7:
push ebp
mov ebp, esp
sub esp, 024h
push ebx
and dword ptr [ebp - 010h], 0
push esi
push edi
mov edi, ecx
mov esi, dword ptr [edi + 098h]
mov ebx, dword ptr [esi]
mov eax, 0FFFFFFh
and ebx, eax
push 1
mov ecx, ebx
and ecx, eax
push 2
mov dword ptr [ebp - 4], ecx
or byte ptr [ebp - 1], 024h
lea eax, [ebp - 018h]
push eax
push esi
push dword ptr [ebp - 4]
mov dword ptr [ebp - 0Ch], ecx
mov ecx, edi
mov dword ptr [ebp - 024h], edi
mov dword ptr [ebp - 01Ch], esi
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 8], eax
jne short loc_7b2432
push 1
push 2
push eax
mov eax, dword ptr [ebp - 0Ch]
push esi
or eax, 011000000h
push eax
mov ecx, edi
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 010h], eax
je near ptr loc_7b25a3
push 1
push 2
lea ecx, [ebp - 018h]
push ecx
push eax
push dword ptr [ebp - 4]
mov ecx, edi
call near ptr sub_7aeeca
test eax, eax
mov dword ptr [ebp - 8], eax
je near ptr loc_7b25a3
loc_7b2432:
mov eax, dword ptr [edi + 098h]
mov eax, dword ptr [eax + 010h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [edi + 014h]
mov esi, dword ptr [ecx + eax*4]
test dword ptr [esi + 020h], 0FFF7FFFFh
jne near ptr loc_7b25a3
push 038h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_7b246a
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
mov dword ptr [ebp - 014h], edi
jmp short loc_7b2471
loc_7b246a:
and dword ptr [ebp - 014h], 0
mov edi, dword ptr [ebp - 014h]
loc_7b2471:
test edi, edi
jne short loc_7b247f
mov eax, 08007000Eh
jmp near ptr loc_7b25a6
loc_7b247f:
cmp dword ptr [ebp - 010h], 0
jne short loc_7b2495
test byte ptr [esi + 022h], 8
jne short loc_7b2495
mov eax, dword ptr [ebp - 0Ch]
or eax, 0F5000000h
jmp short loc_7b249d
loc_7b2495:
mov eax, dword ptr [ebp - 0Ch]
or eax, 0F6000000h
loc_7b249d:
push 0
push ebx
lea ecx, [ebx + ebx*2]
push ecx
push eax
mov ecx, edi
call near ptr sub_785202
test eax, eax
jl near ptr loc_7b25a6
mov esi, dword ptr [ebp - 8]
push esi
mov ecx, edi
call near ptr sub_7854e4
test eax, eax
jl near ptr loc_7b25a6
mov esi, dword ptr [esi + 010h]
mov edi, dword ptr [edi + 010h]
mov eax, ebx
shl eax, 2
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp - 01Ch]
and ecx, 3
rep movsb
mov esi, dword ptr [edx + 8]
mov ecx, ebx
mov ebx, dword ptr [ebp - 014h]
mov edi, dword ptr [ebx + 8]
shl ecx, 3
mov dword ptr [ebp - 020h], ecx
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [ebp - 8]
and ecx, 3
rep movsb
mov edi, dword ptr [ebx + 8]
mov esi, dword ptr [edx + 8]
add edi, dword ptr [ebp - 020h]
mov ecx, eax
shr ecx, 2
add esi, eax
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov esi, dword ptr [ebp - 024h]
mov eax, dword ptr [esi]
push 0
push ebx
mov ecx, esi
call dword ptr [eax + 024h]
test eax, eax
jne short loc_7b259a
mov eax, dword ptr [ebp - 01Ch]
and dword ptr [eax], 0
mov edi, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 010h]
and dword ptr [edi], 0
test eax, eax
je short loc_7b2547
and dword ptr [eax], 0
loc_7b2547:
push dword ptr [ebp - 018h]
mov eax, dword ptr [esi]
push ebx
mov ecx, esi
call dword ptr [eax + 034h]
test eax, eax
jne short loc_7b2577
mov edi, dword ptr [ebp - 018h]
mov eax, dword ptr [esi + 018h]
shl edi, 2
mov ecx, dword ptr [edi + eax*1]
test ecx, ecx
je short loc_7b256d
push 1
call near ptr sub_784bd1
loc_7b256d:
mov eax, dword ptr [esi + 018h]
mov dword ptr [edi + eax*1], ebx
xor eax, eax
jmp short loc_7b25a6
loc_7b2577:
mov eax, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 01Ch]
mov ecx, eax
or ecx, 025000000h
mov dword ptr [edx], ecx
mov ecx, dword ptr [ebp - 4]
mov dword ptr [edi], ecx
mov ecx, dword ptr [ebp - 010h]
test ecx, ecx
je short loc_7b259a
or eax, 011000000h
mov dword ptr [ecx], eax
loc_7b259a:
push 1
mov ecx, ebx
call near ptr sub_784bd1
loc_7b25a3:
xor eax, eax
inc eax
loc_7b25a6:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
