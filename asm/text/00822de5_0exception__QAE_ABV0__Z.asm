.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern _strcpy_0:near
extern _strlen:near
extern unk_887e80:byte
public ??0exception@@QAE@ABV0@@Z
public loc_822e22
public loc_822e28
.text segment byte public use32 'CODE'
??0exception@@QAE@ABV0@@Z:
push esi
mov esi, ecx
push edi
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [esi], offset unk_887e80
mov eax, dword ptr [edi + 8]
test eax, eax
mov dword ptr [esi + 8], eax
je short loc_822e22
push dword ptr [edi + 4]
call near ptr _strlen
inc eax
push eax
call near ptr _malloc
test eax, eax
pop ecx
pop ecx
mov dword ptr [esi + 4], eax
je short loc_822e28
push dword ptr [edi + 4]
push eax
call near ptr _strcpy_0
pop ecx
pop ecx
jmp short loc_822e28
loc_822e22:
mov eax, dword ptr [edi + 4]
mov dword ptr [esi + 4], eax
loc_822e28:
pop edi
mov eax, esi
pop esi
ret 4
.text ends
end
