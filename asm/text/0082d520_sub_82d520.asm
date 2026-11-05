.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtMessageBoxA:near
extern __chkstk:near
extern __imp__GetModuleFileNameA@12:byte
extern __imp__GetStdHandle@4:byte
extern __imp__WriteFile@20:byte
extern _strcat:near
extern _strcpy_0:near
extern _strlen:near
extern aMicrosoftVisua:byte
extern aProgramNameUnk:byte
extern aRuntimeErrorPr:byte
extern a___:byte
extern strncpy:near
extern sub_82aad4:near
extern unk_88c210:byte
extern unk_8e2eb4:byte
extern unk_8e31bc:byte
extern unk_8e3480:byte
extern unk_8e3484:byte
extern unk_c9ac58:byte
public sub_82d520
public loc_82d53e
public loc_82d54d
public loc_82d57d
public loc_82d5b6
public loc_82d5f8
public loc_82d65c
public loc_82d681
.text segment byte public use32 'CODE'
sub_82d520:
push ebp
mov ebp, esp
sub esp, 010Ch
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
mov ecx, dword ptr [ebp + 8]
push ebx
push esi
mov dword ptr [ebp - 4], eax
xor edx, edx
push edi
xor eax, eax
loc_82d53e:
cmp ecx, dword ptr [eax*8 + unk_8e3480]
je short loc_82d54d
inc eax
cmp eax, 012h
jb short loc_82d53e
loc_82d54d:
mov esi, eax
shl esi, 3
cmp ecx, dword ptr [esi + unk_8e3480]
jne near ptr loc_82d681
mov eax, dword ptr ds:[unk_c9ac58]
cmp eax, 1
je near ptr loc_82d65c
cmp eax, edx
jne short loc_82d57d
cmp dword ptr ds:[unk_8e2eb4], 1
je near ptr loc_82d65c
loc_82d57d:
cmp ecx, 0FCh
je near ptr loc_82d681
push 0104h
lea eax, [ebp - 010Ch]
push eax
push edx
mov byte ptr [ebp - 8], dl
call dword ptr ds:[__imp__GetModuleFileNameA@12]
test eax, eax
jne short loc_82d5b6
lea eax, [ebp - 010Ch]
push offset aProgramNameUnk
push eax
call near ptr _strcpy_0
pop ecx
pop ecx
loc_82d5b6:
lea eax, [ebp - 010Ch]
push eax
lea edi, [ebp - 010Ch]
call near ptr _strlen
inc eax
cmp eax, 03Ch
pop ecx
jbe short loc_82d5f8
lea eax, [ebp - 010Ch]
push eax
call near ptr _strlen
mov edi, eax
lea eax, [ebp - 010Ch]
sub eax, 03Bh
push 3
add edi, eax
push offset a___
push edi
call near ptr strncpy
add esp, 010h
loc_82d5f8:
push edi
call near ptr _strlen
push dword ptr [esi + unk_8e3484]
mov ebx, eax
call near ptr _strlen
lea eax, [ebx + eax*1 + 01Ch]
pop ecx
add eax, 3
pop ecx
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov ebx, esp
push offset aRuntimeErrorPr
push ebx
call near ptr _strcpy_0
push edi
push ebx
call near ptr _strcat
push offset unk_88c210
push ebx
call near ptr _strcat
push dword ptr [esi + unk_8e3484]
push ebx
call near ptr _strcat
push 012010h
push offset aMicrosoftVisua
push ebx
call near ptr ___crtMessageBoxA
add esp, 02Ch
jmp short loc_82d681
loc_82d65c:
push edx
lea eax, [ebp + 8]
push eax
lea esi, [esi + unk_8e3484]
push dword ptr [esi]
call near ptr _strlen
pop ecx
push eax
push dword ptr [esi]
push -0Ch
call dword ptr ds:[__imp__GetStdHandle@4]
push eax
call dword ptr ds:[__imp__WriteFile@20]
loc_82d681:
lea esp, [ebp - 0118h]
mov ecx, dword ptr [ebp - 4]
xor ecx, dword ptr [ebp + 4]
call near ptr sub_82aad4
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
