.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__RegCloseKey@4:byte
extern __imp__RegOpenKeyA@12:byte
extern __imp__RegQueryValueExA@24:byte
extern aSoftwareMicr_0:byte
public sub_781898
public loc_7818ef
public loc_7818f1
.text segment byte public use32 'CODE'
sub_781898:
push ebp
mov ebp, esp
push ecx
and dword ptr [ebp - 4], 0
lea eax, [ebp - 4]
push eax
push offset aSoftwareMicr_0
push 080000002h
call dword ptr ds:[__imp__RegOpenKeyA@12]
test eax, eax
jne short loc_7818ef
push esi
lea eax, [ebp + 014h]
push eax
push dword ptr [ebp + 010h]
lea eax, [ebp + 010h]
push eax
push 0
push dword ptr [ebp + 0Ch]
push dword ptr [ebp - 4]
call dword ptr ds:[__imp__RegQueryValueExA@24]
push dword ptr [ebp - 4]
mov esi, eax
call dword ptr ds:[__imp__RegCloseKey@4]
test esi, esi
pop esi
jne short loc_7818ef
mov eax, dword ptr [ebp + 010h]
cmp eax, dword ptr [ebp + 8]
jne short loc_7818ef
xor eax, eax
inc eax
jmp short loc_7818f1
loc_7818ef:
xor eax, eax
loc_7818f1:
leave
ret 010h
.text ends
end
