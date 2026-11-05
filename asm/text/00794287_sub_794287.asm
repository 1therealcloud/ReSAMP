.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7925f1:near
extern sub_79280e:near
extern sub_792cd0:near
extern sub_793eb2:near
public sub_794287
public loc_7942ae
public loc_7942be
public loc_7942c3
public loc_7942ca
public loc_7942f9
public loc_79430d
public loc_79431d
public loc_79431f
public loc_794349
public loc_794365
public loc_79436f
public loc_794378
public loc_794382
.text segment byte public use32 'CODE'
sub_794287:
push ebp
mov ebp, esp
push ecx
push ebx
mov dword ptr [ebp - 4], ecx
mov ecx, dword ptr [ebp + 010h]
xor edx, edx
cmp ecx, edx
push esi
push edi
je short loc_7942be
mov eax, dword ptr [ebp + 014h]
cmp eax, edx
je short loc_7942be
mov dword ptr [ecx], edx
mov dword ptr [eax], edx
mov eax, dword ptr [ebp + 018h]
cmp eax, edx
je short loc_7942ae
mov dword ptr [eax], edx
loc_7942ae:
mov edi, dword ptr [ebp + 8]
cmp edi, edx
jne short loc_7942ca
cmp dword ptr [ebp + 0Ch], edx
je near ptr loc_794382
loc_7942be:
mov eax, 080004005h
loc_7942c3:
pop edi
pop esi
pop ebx
leave
ret 014h
loc_7942ca:
mov ebx, dword ptr [ebp + 0Ch]
cmp ebx, edx
je short loc_7942be
mov ecx, dword ptr [ebp - 4]
push edi
call near ptr sub_79280e
mov ecx, dword ptr [ebp - 4]
push ebx
mov esi, eax
call near ptr sub_79280e
cmp esi, eax
jb short loc_7942f9
mov ecx, dword ptr [ebp - 4]
push 0
push ebx
push edi
call near ptr sub_793eb2
test eax, eax
jne short loc_79431d
loc_7942f9:
mov ecx, dword ptr [ebp - 4]
push 0
push edi
push ebx
call near ptr sub_793eb2
test eax, eax
je short loc_79430d
mov esi, ebx
jmp short loc_79431f
loc_79430d:
mov ecx, dword ptr [ebp - 4]
push 0
push ebx
push edi
call near ptr sub_793eb2
test eax, eax
je short loc_7942be
loc_79431d:
mov esi, edi
loc_79431f:
mov ecx, dword ptr [ebp - 4]
lea eax, [ebp + 0Ch]
push eax
push ebx
push edi
call near ptr sub_792cd0
test eax, eax
jl short loc_7942c3
mov edi, dword ptr [ebp + 0Ch]
cmp dword ptr [esi + 014h], edi
je short loc_794349
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
test eax, eax
je short loc_794365
mov dword ptr [eax + 014h], edi
mov esi, eax
loc_794349:
mov edi, dword ptr [ebp + 018h]
test edi, edi
je short loc_794378
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
test eax, eax
mov dword ptr [edi], eax
push 1
jne short loc_79436f
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax]
loc_794365:
mov eax, 08007000Eh
jmp near ptr loc_7942c3
loc_79436f:
mov ecx, dword ptr [ebp - 4]
push eax
call near ptr sub_7925f1
loc_794378:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [eax], esi
mov eax, dword ptr [ebp + 014h]
mov dword ptr [eax], esi
loc_794382:
xor eax, eax
jmp near ptr loc_7942c3
.text ends
end
