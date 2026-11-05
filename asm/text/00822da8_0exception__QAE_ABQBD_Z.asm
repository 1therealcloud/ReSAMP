.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _malloc:near
extern _strcpy_0:near
extern _strlen:near
extern unk_887e80:byte
public ??0exception@@QAE@ABQBD@Z
public loc_822dd7
.text segment byte public use32 'CODE'
??0exception@@QAE@ABQBD@Z:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov dword ptr [esi], offset unk_887e80
push dword ptr [edi]
call near ptr _strlen
inc eax
push eax
call near ptr _malloc
test eax, eax
pop ecx
pop ecx
mov dword ptr [esi + 4], eax
je short loc_822dd7
push dword ptr [edi]
push eax
call near ptr _strcpy_0
pop ecx
pop ecx
loc_822dd7:
pop edi
mov dword ptr [esi + 8], 1
mov eax, esi
pop esi
ret 4
.text ends
end
