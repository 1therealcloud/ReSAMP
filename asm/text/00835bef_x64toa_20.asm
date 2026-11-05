.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __aulldvrm:near
public _x64toa@20
public loc_835c10
public loc_835c15
public loc_835c33
public loc_835c36
public loc_835c43
public loc_835c47
.text segment byte public use32 'CODE'
_x64toa@20:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
mov ebx, dword ptr [ebp + 8]
push esi
xor ecx, ecx
cmp dword ptr [ebp + 014h], ecx
mov esi, eax
mov eax, dword ptr [ebp + 0Ch]
push edi
je short loc_835c10
mov byte ptr [esi], 02Dh
inc esi
neg ebx
adc eax, ecx
neg eax
loc_835c10:
mov edi, esi
mov dword ptr [ebp + 0Ch], ecx
loc_835c15:
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 010h]
push eax
push ebx
call near ptr __aulldvrm
cmp ecx, 9
mov dword ptr [ebp - 4], ebx
mov ebx, eax
mov eax, edx
jbe short loc_835c33
add cl, 057h
jmp short loc_835c36
loc_835c33:
add cl, 030h
loc_835c36:
mov byte ptr [esi], cl
inc esi
test eax, eax
ja short loc_835c15
jb short loc_835c43
test ebx, ebx
ja short loc_835c15
loc_835c43:
and byte ptr [esi], 0
dec esi
loc_835c47:
mov cl, byte ptr [edi]
mov al, byte ptr [esi]
mov byte ptr [esi], cl
dec esi
mov byte ptr [edi], al
inc edi
cmp edi, esi
jb short loc_835c47
pop edi
pop esi
pop ebx
leave
ret 010h
.text ends
end
