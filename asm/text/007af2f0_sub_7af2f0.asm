.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_784bd1:near
extern sub_784e17:near
extern sub_7851ab:near
extern sub_785202:near
extern sub_7854e4:near
public sub_7af2f0
public loc_7af315
public loc_7af318
public loc_7af327
public loc_7af33d
public loc_7af351
public loc_7af359
public loc_7af3a8
public loc_7af3b2
public loc_7af411
public loc_7af414
public loc_7af41a
public loc_7af425
public loc_7af43a
public loc_7af449
.text segment byte public use32 'CODE'
sub_7af2f0:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push esi
push edi
push 038h
mov esi, ecx
call near ptr _Znwj
xor ebx, ebx
cmp eax, ebx
pop ecx
je short loc_7af315
mov ecx, eax
call near ptr sub_7851ab
mov dword ptr [ebp - 4], eax
jmp short loc_7af318
loc_7af315:
mov dword ptr [ebp - 4], ebx
loc_7af318:
cmp dword ptr [ebp - 4], ebx
jne short loc_7af327
mov edi, 08007000Eh
jmp near ptr loc_7af449
loc_7af327:
mov edx, dword ptr [ebp + 010h]
cmp edx, ebx
mov dword ptr [ebp - 8], ebx
jbe short loc_7af359
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [eax + 010h]
loc_7af33d:
mov edi, dword ptr [eax]
mov edi, dword ptr [ecx + edi*4]
mov edi, dword ptr [edi + 0Ch]
mov ebx, dword ptr [ebp + 8]
cmp dword ptr [ebx + edi*4], -1
je short loc_7af351
inc dword ptr [ebp - 8]
loc_7af351:
add eax, 4
dec edx
jne short loc_7af33d
xor ebx, ebx
loc_7af359:
mov eax, dword ptr [ebp - 8]
imul eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp - 4]
push ebx
push dword ptr [ebp - 8]
push eax
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax]
and eax, 0FF000000h
or eax, dword ptr [ebp - 8]
push eax
call near ptr sub_785202
mov edi, eax
cmp edi, ebx
jl near ptr loc_7af43a
push dword ptr [esi + 098h]
mov ecx, dword ptr [ebp - 4]
call near ptr sub_7854e4
mov edi, eax
cmp edi, ebx
jl near ptr loc_7af43a
cmp dword ptr [ebp + 0Ch], ebx
mov dword ptr [ebp - 0Ch], ebx
jbe short loc_7af425
loc_7af3a8:
xor ecx, ecx
cmp dword ptr [ebp + 010h], ebx
mov dword ptr [ebp - 010h], ebx
jbe short loc_7af41a
loc_7af3b2:
mov eax, dword ptr [esi + 098h]
mov edx, dword ptr [eax + 010h]
mov edx, dword ptr [edx + ecx*4]
mov edi, dword ptr [esi + 014h]
mov edx, dword ptr [edi + edx*4]
mov edx, dword ptr [edx + 0Ch]
mov edi, dword ptr [ebp + 8]
cmp dword ptr [edi + edx*4], -1
je short loc_7af414
mov edx, dword ptr [ebp - 0Ch]
imul edx, dword ptr [ebp + 010h]
mov edi, dword ptr [ebp - 0Ch]
imul edi, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 8]
add edi, dword ptr [ebp - 010h]
mov ebx, dword ptr [ebp - 4]
mov ebx, dword ptr [ebx + 8]
add edx, ecx
mov eax, dword ptr [eax + edx*4]
mov dword ptr [ebx + edi*4], eax
xor ebx, ebx
cmp dword ptr [ebp - 0Ch], ebx
jne short loc_7af411
mov eax, dword ptr [esi + 098h]
mov eax, dword ptr [eax + 010h]
mov edx, dword ptr [ebp - 4]
mov edx, dword ptr [edx + 010h]
mov eax, dword ptr [eax + ecx*4]
mov edi, dword ptr [ebp - 010h]
mov dword ptr [edx + edi*4], eax
loc_7af411:
inc dword ptr [ebp - 010h]
loc_7af414:
inc ecx
cmp ecx, dword ptr [ebp + 010h]
jb short loc_7af3b2
loc_7af41a:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [ebp + 0Ch]
jb short loc_7af3a8
loc_7af425:
push dword ptr [ebp - 4]
mov ecx, esi
call near ptr sub_784e17
mov edi, eax
cmp edi, ebx
jl short loc_7af43a
mov dword ptr [ebp - 4], ebx
xor edi, edi
loc_7af43a:
cmp dword ptr [ebp - 4], ebx
je short loc_7af449
mov ecx, dword ptr [ebp - 4]
push 1
call near ptr sub_784bd1
loc_7af449:
mov eax, edi
pop edi
pop esi
pop ebx
leave
ret 0Ch
.text ends
end
