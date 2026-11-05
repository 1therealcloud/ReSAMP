.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7defe0
public loc_7df045
public loc_7df055
public loc_7df081
public loc_7df0a9
public loc_7df0b8
public loc_7df0bd
public loc_7df0cf
public loc_7df0e6
public loc_7df0ea
public loc_7df0f6
public loc_7df102
public loc_7df114
public loc_7df128
public loc_7df14d
public loc_7df178
public loc_7df17c
public loc_7df186
public loc_7df18e
public loc_7df1a8
public loc_7df1be
public loc_7df1d9
public loc_7df209
public loc_7df215
public loc_7df218
public loc_7df236
public loc_7df24d
.text segment byte public use32 'CODE'
sub_7defe0:
mov eax, dword ptr [esp + 4]
sub esp, 028h
mov cl, byte ptr [eax + 8]
push ebx
push ebp
push esi
cmp cl, 3
push edi
je near ptr loc_7df24d
mov dl, byte ptr [eax + 9]
xor ebx, ebx
mov eax, edx
and eax, 0FFh
test cl, 2
mov ecx, dword ptr [esp + 044h]
mov edi, eax
je short loc_7df045
mov bl, byte ptr [ecx]
mov ebp, 3
mov esi, ebx
xor ebx, ebx
mov bl, byte ptr [ecx + 1]
sub edi, esi
mov dword ptr [esp + 018h], esi
mov esi, ebx
mov ebx, eax
mov dword ptr [esp + 01Ch], esi
sub ebx, esi
mov dword ptr [esp + 02Ch], ebx
xor ebx, ebx
mov bl, byte ptr [ecx + 2]
mov esi, ebx
mov ebx, eax
sub ebx, esi
mov dword ptr [esp + 020h], esi
mov dword ptr [esp + 030h], ebx
jmp short loc_7df055
loc_7df045:
mov bl, byte ptr [ecx + 3]
mov ebp, 1
mov esi, ebx
sub edi, esi
mov dword ptr [esp + 018h], esi
loc_7df055:
mov esi, dword ptr [esp + 03Ch]
mov dword ptr [esp + 028h], edi
mov dword ptr [esp + 044h], ebp
test byte ptr [esi + 8], 4
je short loc_7df081
xor ebx, ebx
mov bl, byte ptr [ecx + 4]
mov esi, ebx
sub eax, esi
mov dword ptr [esp + ebp*4 + 018h], esi
mov dword ptr [esp + ebp*4 + 028h], eax
mov edi, dword ptr [esp + 028h]
inc ebp
mov dword ptr [esp + 044h], ebp
loc_7df081:
cmp dl, 8
jae near ptr loc_7df128
mov esi, dword ptr [esp + 03Ch]
mov cl, byte ptr [ecx + 3]
mov eax, dword ptr [esp + 040h]
cmp cl, 1
mov esi, dword ptr [esi + 4]
jne short loc_7df0a9
cmp dl, 2
jne short loc_7df0a9
mov byte ptr [esp + 03Ch], 055h
jmp short loc_7df0bd
loc_7df0a9:
cmp dl, 4
jne short loc_7df0b8
cmp cl, 3
mov byte ptr [esp + 03Ch], 011h
je short loc_7df0bd
loc_7df0b8:
mov byte ptr [esp + 03Ch], 0FFh
loc_7df0bd:
test esi, esi
jbe near ptr loc_7df24d
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 040h], esi
neg edx
loc_7df0cf:
movzx cx, byte ptr [eax]
cmp edi, edx
mov dword ptr [esp + 044h], ecx
mov byte ptr [eax], 0
mov esi, edi
jle short loc_7df114
mov ebp, edi
neg ebp
jmp short loc_7df0ea
loc_7df0e6:
mov ecx, dword ptr [esp + 044h]
loc_7df0ea:
test esi, esi
jle short loc_7df0f6
mov bl, cl
mov ecx, esi
shl bl, cl
jmp short loc_7df102
loc_7df0f6:
mov ebx, ecx
mov cx, bp
shr bx, cl
and bl, byte ptr [esp + 03Ch]
loc_7df102:
mov cl, byte ptr [eax]
sub ebp, edx
or cl, bl
mov byte ptr [eax], cl
mov ecx, dword ptr [esp + 018h]
sub esi, ecx
cmp esi, edx
jg short loc_7df0e6
loc_7df114:
mov ecx, dword ptr [esp + 040h]
inc eax
dec ecx
mov dword ptr [esp + 040h], ecx
jne short loc_7df0cf
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
loc_7df128:
jne near ptr loc_7df1be
mov eax, dword ptr [esp + 03Ch]
mov esi, dword ptr [esp + 040h]
xor ecx, ecx
mov eax, dword ptr [eax]
mov dword ptr [esp + 040h], ecx
imul eax, ebp
test eax, eax
mov dword ptr [esp + 010h], eax
jbe near ptr loc_7df24d
loc_7df14d:
mov eax, ecx
xor edx, edx
div ebp
movzx bx, byte ptr [esi]
mov dword ptr [esp + 044h], ebx
mov byte ptr [esi], 0
mov eax, dword ptr [esp + edx*4 + 028h]
mov edx, dword ptr [esp + edx*4 + 018h]
mov edi, edx
neg edi
cmp eax, edi
jle short loc_7df1a8
mov ecx, eax
neg ecx
mov dword ptr [esp + 03Ch], ecx
jmp short loc_7df17c
loc_7df178:
mov ebx, dword ptr [esp + 044h]
loc_7df17c:
test eax, eax
jle short loc_7df186
mov ecx, eax
shl bl, cl
jmp short loc_7df18e
loc_7df186:
mov cx, word ptr [esp + 03Ch]
shr bx, cl
loc_7df18e:
mov cl, byte ptr [esi]
sub eax, edx
or cl, bl
mov ebx, dword ptr [esp + 03Ch]
sub ebx, edi
cmp eax, edi
mov byte ptr [esi], cl
mov dword ptr [esp + 03Ch], ebx
jg short loc_7df178
mov ecx, dword ptr [esp + 040h]
loc_7df1a8:
mov eax, dword ptr [esp + 010h]
inc ecx
inc esi
cmp ecx, eax
mov dword ptr [esp + 040h], ecx
jb short loc_7df14d
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
loc_7df1be:
mov ecx, dword ptr [esp + 03Ch]
mov edi, dword ptr [esp + 040h]
mov eax, dword ptr [ecx]
xor ecx, ecx
imul eax, ebp
test eax, eax
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 040h], ecx
jbe short loc_7df24d
loc_7df1d9:
mov eax, ecx
xor edx, edx
div ebp
movzx si, byte ptr [edi]
movzx ax, byte ptr [edi + 1]
shl esi, 8
xor ebx, ebx
add esi, eax
mov eax, dword ptr [esp + edx*4 + 028h]
mov edx, dword ptr [esp + edx*4 + 018h]
mov dword ptr [esp + 010h], edx
neg edx
cmp eax, edx
jle short loc_7df236
mov ecx, eax
neg ecx
mov dword ptr [esp + 03Ch], ecx
loc_7df209:
test eax, eax
mov ebp, esi
jle short loc_7df215
mov ecx, eax
shl ebp, cl
jmp short loc_7df218
loc_7df215:
shr bp, cl
loc_7df218:
mov ecx, dword ptr [esp + 010h]
or ebx, ebp
sub eax, ecx
mov ecx, dword ptr [esp + 03Ch]
sub ecx, edx
cmp eax, edx
mov dword ptr [esp + 03Ch], ecx
jg short loc_7df209
mov ebp, dword ptr [esp + 044h]
mov ecx, dword ptr [esp + 040h]
loc_7df236:
xor edx, edx
mov eax, dword ptr [esp + 014h]
mov dl, bh
mov byte ptr [edi], dl
inc edi
mov byte ptr [edi], bl
inc edi
inc ecx
cmp ecx, eax
mov dword ptr [esp + 040h], ecx
jb short loc_7df1d9
loc_7df24d:
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
