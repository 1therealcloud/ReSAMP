.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MD5Transform:near
public _MD5Update
public loc_401079
public loc_40109c
public loc_4010bf
public loc_401101
public loc_401108
public loc_401165
public loc_40117f
public loc_401184
public loc_401186
.text segment byte public use32 'CODE'
_MD5Update:
push ebp
mov ebp, esp
sub esp, 050h
push ebx
push esi
push edi
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
shr eax, 3
and eax, 03Fh
mov dword ptr [ebp - 04Ch], eax
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebp + 010h]
lea eax, [eax + ecx*8]
mov ecx, dword ptr [ebp + 8]
cmp eax, dword ptr [ecx]
jae short loc_401079
mov eax, dword ptr [ebp + 8]
inc dword ptr [eax + 4]
loc_401079:
mov eax, dword ptr [ebp + 010h]
shl eax, 3
mov ecx, dword ptr [ebp + 8]
add dword ptr [ecx], eax
mov eax, dword ptr [ebp + 010h]
shr eax, 01Dh
mov ecx, dword ptr [ebp + 8]
add dword ptr [ecx + 4], eax
cmp dword ptr [ebp - 04Ch], 0
jne short loc_4010bf
test byte ptr [ebp + 0Ch], 3
jne short loc_4010bf
loc_40109c:
cmp dword ptr [ebp + 010h], 040h
jb short loc_4010bf
mov eax, dword ptr [ebp + 0Ch]
push eax
mov eax, dword ptr [ebp + 8]
add eax, 8
push eax
call near ptr _MD5Transform
add esp, 8
sub dword ptr [ebp + 010h], 040h
add dword ptr [ebp + 0Ch], 040h
jmp short loc_40109c
loc_4010bf:
mov eax, dword ptr [ebp + 010h]
mov dword ptr [ebp - 050h], eax
dec dword ptr [ebp + 010h]
cmp dword ptr [ebp - 050h], 0
je near ptr loc_401184
mov eax, dword ptr [ebp + 0Ch]
mov al, byte ptr [eax]
mov ecx, dword ptr [ebp - 04Ch]
mov edx, dword ptr [ebp + 8]
mov byte ptr [ecx + edx*1 + 018h], al
inc dword ptr [ebp + 0Ch]
inc dword ptr [ebp - 04Ch]
cmp dword ptr [ebp - 04Ch], 040h
jne near ptr loc_40117f
mov dword ptr [ebp - 044h], 0
mov dword ptr [ebp - 048h], 0
jmp short loc_401108
loc_401101:
inc dword ptr [ebp - 044h]
add dword ptr [ebp - 048h], 4
loc_401108:
cmp dword ptr [ebp - 044h], 010h
jae short loc_401165
mov eax, dword ptr [ebp - 048h]
mov ecx, dword ptr [ebp + 8]
mov al, byte ptr [eax + ecx*1 + 019h]
and eax, 0FFh
shl eax, 8
mov ecx, dword ptr [ebp - 048h]
mov edx, dword ptr [ebp + 8]
mov cl, byte ptr [ecx + edx*1 + 01Bh]
and ecx, 0FFh
shl ecx, 018h
or eax, ecx
mov ecx, dword ptr [ebp - 048h]
mov edx, dword ptr [ebp + 8]
mov cl, byte ptr [ecx + edx*1 + 01Ah]
and ecx, 0FFh
shl ecx, 010h
or eax, ecx
mov ecx, dword ptr [ebp - 048h]
mov edx, dword ptr [ebp + 8]
mov cl, byte ptr [ecx + edx*1 + 018h]
and ecx, 0FFh
or eax, ecx
mov ecx, dword ptr [ebp - 044h]
mov dword ptr [ebp + ecx*4 - 040h], eax
jmp short loc_401101
loc_401165:
lea eax, [ebp - 040h]
push eax
mov eax, dword ptr [ebp + 8]
add eax, 8
push eax
call near ptr _MD5Transform
add esp, 8
mov dword ptr [ebp - 04Ch], 0
loc_40117f:
jmp near ptr loc_4010bf
loc_401184:
jmp short loc_401186
loc_401186:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
