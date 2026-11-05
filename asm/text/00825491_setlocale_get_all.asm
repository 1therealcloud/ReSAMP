.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Source:byte
extern __strcats:near
extern _free:near
extern _malloc:near
extern _strcat:near
extern _strcmp:near
extern unk_888264:byte
extern unk_8e3054:byte
extern unk_8e305c:byte
extern unk_8e3060:byte
extern unk_8e306c:byte
extern unk_8e3090:byte
public __setlocale_get_all
public loc_8254b4
public loc_8254e3
public loc_825508
public loc_825536
.text segment byte public use32 'CODE'
__setlocale_get_all:
mov eax, dword ptr ds:[unk_8e3054]
push ebp
xor ebp, ebp
inc ebp
test eax, eax
jne short loc_8254b4
push 0351h
call near ptr _malloc
test eax, eax
pop ecx
mov dword ptr ds:[unk_8e3054], eax
jne short loc_8254b4
pop ebp
ret
loc_8254b4:
and byte ptr [eax], 0
push ebx
push esi
push edi
push dword ptr ds:[unk_8e3060]
mov edi, offset unk_888264
push edi
push dword ptr ds:[unk_8e305c]
push 3
push dword ptr ds:[unk_8e3054]
call near ptr __strcats
mov esi, offset unk_8e3060
add esp, 014h
mov ebx, esi
loc_8254e3:
push offset Source
push dword ptr ds:[unk_8e3054]
call near ptr _strcat
add esi, 0Ch
push dword ptr [esi]
push dword ptr [ebx]
call near ptr _strcmp
add esp, 010h
test eax, eax
je short loc_825508
xor ebp, ebp
loc_825508:
push dword ptr [esi]
mov ebx, esi
push edi
push dword ptr [esi - 4]
push 3
push dword ptr ds:[unk_8e3054]
call near ptr __strcats
add esp, 014h
cmp esi, offset unk_8e3090
jl short loc_8254e3
test ebp, ebp
pop edi
pop esi
pop ebx
jne short loc_825536
mov eax, dword ptr ds:[unk_8e3054]
pop ebp
ret
loc_825536:
push dword ptr ds:[unk_8e3054]
call near ptr _free
and dword ptr ds:[unk_8e3054], 0
mov eax, dword ptr ds:[unk_8e306c]
pop ecx
pop ebp
ret
.text ends
end
