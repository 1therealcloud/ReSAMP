.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___wtomb_environ:near
extern __imp__SetEnvironmentVariableA@8:byte
extern __mbschr:near
extern _copy_environ:near
extern _findenv:near
extern _free:near
extern _malloc:near
extern _realloc:near
extern _strcpy_0:near
extern _strlen:near
extern unk_c9ac28:byte
extern unk_c9ac2c:byte
extern unk_c9ac30:byte
public ___crtsetenv
public loc_835013
public loc_83502d
public loc_835030
public loc_835035
public loc_83506c
public loc_8350a4
public loc_8350ad
public loc_8350c5
public loc_8350d5
public loc_8350f6
public loc_8350fb
public loc_83514b
public loc_835152
public loc_835161
public loc_835169
public loc_835170
.text segment byte public use32 'CODE'
___crtsetenv:
push ebp
mov ebp, esp
sub esp, 0Ch
push ebx
xor ebx, ebx
cmp dword ptr [ebp + 8], ebx
push esi
push edi
mov dword ptr [ebp - 8], ebx
je short loc_83502d
push 03Dh
push dword ptr [ebp + 8]
call near ptr __mbschr
mov esi, eax
cmp esi, ebx
pop ecx
pop ecx
mov dword ptr [ebp - 0Ch], esi
je short loc_83502d
cmp dword ptr [ebp + 8], esi
je short loc_83502d
xor eax, eax
cmp byte ptr [esi + 1], al
sete al
mov dword ptr [ebp - 4], eax
mov eax, dword ptr ds:[unk_c9ac28]
cmp eax, dword ptr ds:[unk_c9ac2c]
jne short loc_835013
mov edi, eax
call near ptr _copy_environ
mov dword ptr ds:[unk_c9ac28], eax
loc_835013:
cmp eax, ebx
jne short loc_83506c
cmp dword ptr [ebp + 0Ch], ebx
je short loc_835035
cmp dword ptr ds:[unk_c9ac30], ebx
je short loc_835035
call near ptr ___wtomb_environ
test eax, eax
je short loc_83506c
loc_83502d:
or eax, 0FFFFFFFFh
loc_835030:
pop edi
pop esi
pop ebx
leave
ret
loc_835035:
cmp dword ptr [ebp - 4], ebx
jne near ptr loc_835170
push 4
call near ptr _malloc
cmp eax, ebx
pop ecx
mov dword ptr ds:[unk_c9ac28], eax
je short loc_83502d
mov dword ptr [eax], ebx
cmp dword ptr ds:[unk_c9ac30], ebx
jne short loc_83506c
push 4
call near ptr _malloc
cmp eax, ebx
pop ecx
mov dword ptr ds:[unk_c9ac30], eax
je short loc_83502d
mov dword ptr [eax], ebx
loc_83506c:
mov ebx, dword ptr ds:[unk_c9ac28]
mov edi, esi
mov esi, dword ptr [ebp + 8]
sub edi, esi
push esi
call near ptr _findenv
mov edi, eax
test edi, edi
pop ecx
jl short loc_8350c5
cmp dword ptr [ebx], 0
je short loc_8350c5
lea esi, [ebx + edi*4]
push dword ptr [esi]
call near ptr _free
xor eax, eax
cmp dword ptr [ebp - 4], eax
pop ecx
jne short loc_8350ad
mov eax, dword ptr [ebp + 8]
mov dword ptr [esi], eax
jmp short loc_8350fb
loc_8350a4:
mov ecx, dword ptr [esi + 4]
mov dword ptr [esi], ecx
inc edi
add esi, 4
loc_8350ad:
cmp dword ptr [esi], eax
jne short loc_8350a4
mov eax, edi
shl eax, 2
push eax
push ebx
call near ptr _realloc
test eax, eax
pop ecx
pop ecx
je short loc_8350fb
jmp short loc_8350f6
loc_8350c5:
cmp dword ptr [ebp - 4], 0
jne near ptr loc_835169
test edi, edi
jge short loc_8350d5
neg edi
loc_8350d5:
lea eax, [edi*4 + 8]
push eax
push ebx
call near ptr _realloc
test eax, eax
pop ecx
pop ecx
je near ptr loc_83502d
lea ecx, [eax + edi*4]
and dword ptr [ecx + 4], 0
mov dword ptr [ecx], esi
loc_8350f6:
mov dword ptr ds:[unk_c9ac28], eax
loc_8350fb:
cmp dword ptr [ebp + 0Ch], 0
je short loc_835152
push dword ptr [ebp + 8]
call near ptr _strlen
inc eax
inc eax
push eax
call near ptr _malloc
mov esi, eax
test esi, esi
pop ecx
pop ecx
je short loc_835152
push dword ptr [ebp + 8]
push esi
call near ptr _strcpy_0
mov eax, esi
sub eax, dword ptr [ebp + 8]
pop ecx
add eax, dword ptr [ebp - 0Ch]
pop ecx
and byte ptr [eax], 0
mov ecx, dword ptr [ebp - 4]
inc eax
neg ecx
sbb ecx, ecx
not ecx
and ecx, eax
push ecx
push esi
call dword ptr ds:[__imp__SetEnvironmentVariableA@8]
test eax, eax
jne short loc_83514b
or dword ptr [ebp - 8], 0FFFFFFFFh
loc_83514b:
push esi
call near ptr _free
pop ecx
loc_835152:
cmp dword ptr [ebp - 4], 0
je short loc_835161
push dword ptr [ebp + 8]
call near ptr _free
pop ecx
loc_835161:
mov eax, dword ptr [ebp - 8]
jmp near ptr loc_835030
loc_835169:
push esi
call near ptr _free
pop ecx
loc_835170:
xor eax, eax
jmp near ptr loc_835030
.text ends
end
