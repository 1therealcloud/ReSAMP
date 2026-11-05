.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_82b867:near
public __flush
public loc_823d6d
public loc_823d74
public loc_823d75
.text segment byte public use32 'CODE'
__flush:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 0Ch]
mov ecx, eax
and cl, 3
xor ebx, ebx
cmp cl, 2
jne short loc_823d75
test ax, 0108h
je short loc_823d75
mov eax, dword ptr [esi + 8]
push edi
mov edi, dword ptr [esi]
sub edi, eax
test edi, edi
jle short loc_823d74
push edi
push eax
push dword ptr [esi + 010h]
call near ptr sub_82b867
add esp, 0Ch
cmp eax, edi
jne short loc_823d6d
mov eax, dword ptr [esi + 0Ch]
test al, al
jns short loc_823d74
and eax, 0FFFFFFFDh
mov dword ptr [esi + 0Ch], eax
jmp short loc_823d74
loc_823d6d:
or dword ptr [esi + 0Ch], 020h
or ebx, 0FFFFFFFFh
loc_823d74:
pop edi
loc_823d75:
mov eax, dword ptr [esi + 8]
and dword ptr [esi + 4], 0
mov dword ptr [esi], eax
pop esi
mov eax, ebx
pop ebx
ret
.text ends
end
