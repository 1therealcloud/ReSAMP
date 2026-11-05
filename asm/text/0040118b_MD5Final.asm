.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _MD5Transform:near
extern _MD5Update:near
extern unk_c9e068:byte
public _MD5Final
public loc_4011c6
public loc_4011d1
public loc_4011f6
public loc_4011fd
public loc_40125a
public loc_40127d
public loc_401284
public loc_4012e2
public loc_4012e4
.text segment byte public use32 'CODE'
_MD5Final:
push ebp
mov ebp, esp
sub esp, 050h
push ebx
push esi
push edi
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax + 4]
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
shr eax, 3
and eax, 03Fh
mov dword ptr [ebp - 050h], eax
cmp dword ptr [ebp - 050h], 038h
jl short loc_4011c6
mov eax, 078h
sub eax, dword ptr [ebp - 050h]
mov dword ptr [ebp - 044h], eax
jmp short loc_4011d1
loc_4011c6:
mov eax, 038h
sub eax, dword ptr [ebp - 050h]
mov dword ptr [ebp - 044h], eax
loc_4011d1:
mov eax, dword ptr [ebp - 044h]
push eax
push offset unk_c9e068
mov eax, dword ptr [ebp + 8]
push eax
call near ptr _MD5Update
add esp, 0Ch
mov dword ptr [ebp - 048h], 0
mov dword ptr [ebp - 04Ch], 0
jmp short loc_4011fd
loc_4011f6:
inc dword ptr [ebp - 048h]
add dword ptr [ebp - 04Ch], 4
loc_4011fd:
cmp dword ptr [ebp - 048h], 0Eh
jae short loc_40125a
mov eax, dword ptr [ebp - 04Ch]
mov ecx, dword ptr [ebp + 8]
mov al, byte ptr [eax + ecx*1 + 01Ah]
and eax, 0FFh
shl eax, 010h
mov ecx, dword ptr [ebp - 04Ch]
mov edx, dword ptr [ebp + 8]
mov cl, byte ptr [ecx + edx*1 + 01Bh]
and ecx, 0FFh
shl ecx, 018h
or eax, ecx
mov ecx, dword ptr [ebp - 04Ch]
mov edx, dword ptr [ebp + 8]
mov cl, byte ptr [ecx + edx*1 + 019h]
and ecx, 0FFh
shl ecx, 8
or eax, ecx
mov ecx, dword ptr [ebp - 04Ch]
mov edx, dword ptr [ebp + 8]
mov cl, byte ptr [ecx + edx*1 + 018h]
and ecx, 0FFh
or eax, ecx
mov ecx, dword ptr [ebp - 048h]
mov dword ptr [ebp + ecx*4 - 040h], eax
jmp short loc_4011f6
loc_40125a:
lea eax, [ebp - 040h]
push eax
mov eax, dword ptr [ebp + 8]
add eax, 8
push eax
call near ptr _MD5Transform
add esp, 8
mov dword ptr [ebp - 048h], 0
mov dword ptr [ebp - 04Ch], 0
jmp short loc_401284
loc_40127d:
inc dword ptr [ebp - 048h]
add dword ptr [ebp - 04Ch], 4
loc_401284:
cmp dword ptr [ebp - 048h], 4
jae short loc_4012e2
mov eax, dword ptr [ebp - 048h]
mov ecx, dword ptr [ebp + 8]
mov al, byte ptr [ecx + eax*4 + 8]
mov ecx, dword ptr [ebp - 04Ch]
mov edx, dword ptr [ebp + 8]
mov byte ptr [ecx + edx*1 + 058h], al
mov eax, dword ptr [ebp - 048h]
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx + eax*4 + 8]
mov ecx, dword ptr [ebp - 04Ch]
mov edx, dword ptr [ebp + 8]
mov byte ptr [ecx + edx*1 + 059h], ah
mov eax, dword ptr [ebp - 048h]
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx + eax*4 + 8]
shr eax, 010h
mov ecx, dword ptr [ebp - 04Ch]
mov edx, dword ptr [ebp + 8]
mov byte ptr [ecx + edx*1 + 05Ah], al
mov eax, dword ptr [ebp - 048h]
mov ecx, dword ptr [ebp + 8]
mov eax, dword ptr [ecx + eax*4 + 8]
shr eax, 018h
mov ecx, dword ptr [ebp - 04Ch]
mov edx, dword ptr [ebp + 8]
mov byte ptr [ecx + edx*1 + 05Bh], al
jmp short loc_40127d
loc_4012e2:
jmp short loc_4012e4
loc_4012e4:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
