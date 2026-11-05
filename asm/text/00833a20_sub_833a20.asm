.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtMessageBoxA:near
extern __chkstk:near
extern __exit:near
extern __imp_GetModuleFileNameA:byte
extern __try:near
extern _strcat:near
extern _strcpy_0:near
extern _strlen:near
extern aABufferOverrun:byte
extern aASecurityError:byte
extern aBufferOverrunD:byte
extern aMicrosoftVisua:byte
extern aProgram:byte
extern aProgramNameUnk:byte
extern aUnknownSecurit:byte
extern a___:byte
extern strncpy:near
extern unk_88c210:byte
extern unk_88dd40:byte
extern unk_8e31bc:byte
extern unk_c9af90:byte
public sub_833a20
public loc_833a52
public loc_833a64
public loc_833a7d
public loc_833a8e
public loc_833abb
public loc_833aff
public loc_833b62
.text segment byte public use32 'CODE'
sub_833a20:
push 0118h
push offset unk_88dd40
call near ptr __try
mov eax, dword ptr ds:[unk_8e31bc]
xor eax, dword ptr [ebp + 4]
mov dword ptr [ebp - 01Ch], eax
mov eax, dword ptr ds:[unk_c9af90]
xor ecx, ecx
cmp eax, ecx
je short loc_833a64
mov dword ptr [ebp - 4], ecx
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call eax
pop ecx
pop ecx
loc_833a52:
or dword ptr [ebp - 4], 0FFFFFFFFh
jmp near ptr loc_833b62
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
jmp short loc_833a52
loc_833a64:
mov eax, dword ptr [ebp + 8]
dec eax
je short loc_833a7d
mov edi, offset aUnknownSecurit
mov dword ptr [ebp - 020h], offset aASecurityError
mov esi, 0D4h
jmp short loc_833a8e
loc_833a7d:
mov edi, offset aBufferOverrunD
mov dword ptr [ebp - 020h], offset aABufferOverrun
mov esi, 0B9h
loc_833a8e:
mov byte ptr [ebp - 024h], cl
push 0104h
lea eax, [ebp - 0128h]
push eax
push ecx
call dword ptr ds:[__imp_GetModuleFileNameA]
test eax, eax
jne short loc_833abb
push offset aProgramNameUnk
lea eax, [ebp - 0128h]
push eax
call near ptr _strcpy_0
pop ecx
pop ecx
loc_833abb:
lea ebx, [ebp - 0128h]
lea eax, [ebp - 0128h]
push eax
call near ptr _strlen
pop ecx
add eax, 0Bh
cmp eax, 03Ch
jbe short loc_833aff
lea eax, [ebp - 0128h]
push eax
call near ptr _strlen
mov ebx, eax
lea eax, [ebp - 0128h]
sub eax, 031h
add ebx, eax
push 3
push offset a___
push ebx
call near ptr strncpy
add esp, 010h
loc_833aff:
push ebx
call near ptr _strlen
pop ecx
lea eax, [eax + esi*1 + 0Ch]
add eax, 3
and eax, 0FFFFFFFCh
call near ptr __chkstk
mov dword ptr [ebp - 018h], esp
mov esi, esp
push edi
push esi
call near ptr _strcpy_0
mov edi, offset unk_88c210
push edi
push esi
call near ptr _strcat
push offset aProgram
push esi
call near ptr _strcat
push ebx
push esi
call near ptr _strcat
push edi
push esi
call near ptr _strcat
push dword ptr [ebp - 020h]
push esi
call near ptr _strcat
push 012010h
push offset aMicrosoftVisua
push esi
call near ptr ___crtMessageBoxA
add esp, 03Ch
loc_833b62:
push 3
call near ptr __exit
db 0CCh ; int3 
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9af90]
mov dword ptr ds:[unk_c9af90], ecx
ret
.text ends
end
