.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_77f17e
public loc_77f1b0
public loc_77f1ce
public loc_77f1dd
public loc_77f1e3
public loc_77f1f7
public loc_77f207
public loc_77f20f
public loc_77f215
public loc_77f218
.text segment byte public use32 'CODE'
sub_77f17e:
push ebp
mov ebp, esp
push ecx
push ecx
push ebx
mov ebx, ecx
mov ecx, dword ptr [ebp + 0Ch]
mov dx, word ptr [ecx + 0Ah]
test dx, dx
je short loc_77f1e3
mov eax, dword ptr [ecx + 0Ch]
and dword ptr [ebp + 0Ch], 0
push edi
mov edi, dword ptr [ebx + 0Ch]
movzx ecx, dx
add eax, edi
test ecx, ecx
jbe short loc_77f1dd
add eax, 4
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 8], ecx
push esi
loc_77f1b0:
mov eax, dword ptr [eax]
test eax, eax
je short loc_77f1ce
lea esi, [eax + edi*1]
push esi
push dword ptr [ebp + 8]
mov ecx, ebx
call near ptr sub_77f17e
movzx ecx, word ptr [esi + 8]
imul eax, ecx
add dword ptr [ebp + 0Ch], eax
loc_77f1ce:
mov eax, dword ptr [ebp - 4]
add eax, 8
dec dword ptr [ebp - 8]
mov dword ptr [ebp - 4], eax
jne short loc_77f1b0
pop esi
loc_77f1dd:
mov eax, dword ptr [ebp + 0Ch]
pop edi
jmp short loc_77f218
loc_77f1e3:
mov eax, dword ptr [ebp + 8]
cmp word ptr [eax + 4], 0
jne short loc_77f1f7
movzx eax, word ptr [ecx + 6]
movzx ecx, word ptr [ecx + 4]
jmp short loc_77f215
loc_77f1f7:
cmp word ptr [ecx], 3
je short loc_77f207
movzx eax, word ptr [ecx + 6]
movzx ecx, word ptr [ecx + 4]
jmp short loc_77f20f
loc_77f207:
movzx eax, word ptr [ecx + 4]
movzx ecx, word ptr [ecx + 6]
loc_77f20f:
add eax, 3
sar eax, 2
loc_77f215:
imul eax, ecx
loc_77f218:
pop ebx
leave
ret 8
.text ends
end
