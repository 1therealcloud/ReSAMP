.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__FreeEnvironmentStringsA@4:byte
extern __imp__FreeEnvironmentStringsW@4:byte
extern __imp__GetEnvironmentStrings@0:byte
extern __imp__GetEnvironmentStringsW@0:byte
extern __imp__GetLastError@0:byte
extern __imp__WideCharToMultiByte@32:byte
extern _free:near
extern _malloc:near
extern sub_8266f0:near
extern unk_c9aee0:byte
public ___crtGetEnvironmentStringsA
public loc_82dbf8
public loc_82dc0c
public loc_82dc11
public loc_82dc16
public loc_82dc22
public loc_82dc29
public loc_82dc37
public loc_82dc84
public loc_82dc88
public loc_82dc93
public loc_82dc9b
public loc_82dc9f
public loc_82dcaf
public loc_82dcb9
public loc_82dccf
public loc_82dcda
public loc_82dce3
.text segment byte public use32 'CODE'
___crtGetEnvironmentStringsA:
push ecx
push ecx
mov eax, dword ptr ds:[unk_c9aee0]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[__imp__GetEnvironmentStringsW@0]
xor ebx, ebx
xor esi, esi
cmp eax, ebx
push 2
pop ebp
jne short loc_82dc11
call edi
mov esi, eax
cmp esi, ebx
je short loc_82dbf8
mov dword ptr ds:[unk_c9aee0], 1
jmp short loc_82dc16
loc_82dbf8:
call dword ptr ds:[__imp__GetLastError@0]
cmp eax, 078h
jne short loc_82dc0c
mov eax, ebp
mov dword ptr ds:[unk_c9aee0], eax
jmp short loc_82dc11
loc_82dc0c:
mov eax, dword ptr ds:[unk_c9aee0]
loc_82dc11:
cmp eax, 1
jne short loc_82dc93
loc_82dc16:
cmp esi, ebx
jne short loc_82dc22
call edi
mov esi, eax
cmp esi, ebx
je short loc_82dc9b
loc_82dc22:
cmp word ptr [esi], bx
mov eax, esi
je short loc_82dc37
loc_82dc29:
add eax, ebp
cmp word ptr [eax], bx
jne short loc_82dc29
add eax, ebp
cmp word ptr [eax], bx
jne short loc_82dc29
loc_82dc37:
mov edi, dword ptr ds:[__imp__WideCharToMultiByte@32]
push ebx
push ebx
push ebx
sub eax, esi
push ebx
sar eax, 1
inc eax
push eax
push esi
push ebx
push ebx
mov dword ptr [esp + 034h], eax
call edi
mov ebp, eax
cmp ebp, ebx
je short loc_82dc88
push ebp
call near ptr _malloc
cmp eax, ebx
pop ecx
mov dword ptr [esp + 010h], eax
je short loc_82dc88
push ebx
push ebx
push ebp
push eax
push dword ptr [esp + 024h]
push esi
push ebx
push ebx
call edi
test eax, eax
jne short loc_82dc84
push dword ptr [esp + 010h]
call near ptr _free
pop ecx
mov dword ptr [esp + 010h], ebx
loc_82dc84:
mov ebx, dword ptr [esp + 010h]
loc_82dc88:
push esi
call dword ptr ds:[__imp__FreeEnvironmentStringsW@4]
mov eax, ebx
jmp short loc_82dce3
loc_82dc93:
cmp eax, ebp
je short loc_82dc9f
cmp eax, ebx
je short loc_82dc9f
loc_82dc9b:
xor eax, eax
jmp short loc_82dce3
loc_82dc9f:
call dword ptr ds:[__imp__GetEnvironmentStrings@0]
mov esi, eax
cmp esi, ebx
je short loc_82dc9b
cmp byte ptr [esi], bl
je short loc_82dcb9
loc_82dcaf:
inc eax
cmp byte ptr [eax], bl
jne short loc_82dcaf
inc eax
cmp byte ptr [eax], bl
jne short loc_82dcaf
loc_82dcb9:
sub eax, esi
inc eax
mov ebp, eax
push ebp
call near ptr _malloc
mov edi, eax
cmp edi, ebx
pop ecx
jne short loc_82dccf
xor edi, edi
jmp short loc_82dcda
loc_82dccf:
push ebp
push esi
push edi
call near ptr sub_8266f0
add esp, 0Ch
loc_82dcda:
push esi
call dword ptr ds:[__imp__FreeEnvironmentStringsA@4]
mov eax, edi
loc_82dce3:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
pop ecx
ret
.text ends
end
