.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_883728:byte
extern unk_8837a0:byte
extern unk_883d70:byte
extern unk_883e70:byte
extern unk_883f70:byte
extern unk_884070:byte
extern unk_8840e8:byte
public sub_7e8e70
public loc_7e8e8f
public loc_7e8f2c
public loc_7e8f41
public loc_7e8fd2
public loc_7e8ff2
public loc_7e9067
public loc_7e9072
public loc_7e9078
public loc_7e908b
public loc_7e909a
public loc_7e9114
public loc_7e9124
public loc_7e91af
public loc_7e91ba
public loc_7e91c0
public loc_7e91d2
public loc_7e924d
public loc_7e9260
.text segment byte public use32 'CODE'
sub_7e8e70:
mov eax, dword ptr [esp + 4]
sub esp, 8
mov ecx, dword ptr [eax + 01698h]
push ebx
mov ebx, dword ptr [esp + 014h]
push ebp
push esi
push edi
xor edi, edi
test ecx, ecx
je near ptr loc_7e91d2
loc_7e8e8f:
mov ecx, dword ptr [eax + 0169Ch]
mov edx, dword ptr [eax + 01690h]
xor ebp, ebp
mov bp, word ptr [ecx + edi*2]
xor ecx, ecx
mov cl, byte ptr [edi + edx*1]
inc edi
mov esi, ecx
mov ecx, dword ptr [eax + 016B4h]
test ebp, ebp
mov dword ptr [esp + 014h], edi
jne near ptr loc_7e8f41
mov bp, word ptr [ebx + esi*4 + 2]
mov edx, 010h
sub edx, ebp
cmp ecx, edx
jle short loc_7e8f2c
xor edi, edi
mov dword ptr [esp + 01Ch], ebx
mov di, word ptr [ebx + esi*4]
mov edx, edi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + 8]
inc edx
mov dword ptr [eax + 014h], edx
mov esi, edx
mov dl, byte ptr [eax + 016B1h]
mov ebx, dword ptr [esp + 01Ch]
mov byte ptr [esi + ecx*1], dl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr di, cl
lea ecx, [edx + ebp*1 - 010h]
mov word ptr [eax + 016B0h], di
jmp near ptr loc_7e91ba
loc_7e8f2c:
mov dx, word ptr [ebx + esi*4]
shl dx, cl
or word ptr [eax + 016B0h], dx
add ecx, ebp
jmp near ptr loc_7e91ba
loc_7e8f41:
xor edx, edx
xor edi, edi
mov dl, byte ptr [esi + unk_883f70]
mov dword ptr [esp + 01Ch], edx
mov di, word ptr [ebx + edx*4 + 0406h]
mov ebx, 010h
sub ebx, edi
mov dword ptr [esp + 010h], edi
cmp ecx, ebx
mov ebx, dword ptr [esp + 020h]
jle short loc_7e8fd2
xor edi, edi
mov di, word ptr [ebx + edx*4 + 0404h]
mov edx, edi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr di, cl
mov ecx, dword ptr [esp + 010h]
lea edx, [edx + ecx*1 - 010h]
mov dword ptr [eax + 016B4h], edx
mov edx, dword ptr [esp + 01Ch]
mov word ptr [eax + 016B0h], di
jmp short loc_7e8ff2
loc_7e8fd2:
mov bx, word ptr [ebx + edx*4 + 0404h]
shl bx, cl
mov ecx, dword ptr [eax + 016B4h]
or word ptr [eax + 016B0h], bx
add ecx, edi
mov dword ptr [eax + 016B4h], ecx
loc_7e8ff2:
mov edi, dword ptr [edx*4 + unk_883728]
test edi, edi
je short loc_7e9078
mov ecx, dword ptr [edx*4 + unk_884070]
mov edx, 010h
sub esi, ecx
mov ecx, dword ptr [eax + 016B4h]
sub edx, edi
cmp ecx, edx
jle short loc_7e9067
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
lea ecx, [edx + edi*1 - 010h]
mov word ptr [eax + 016B0h], si
jmp short loc_7e9072
loc_7e9067:
shl esi, cl
or word ptr [eax + 016B0h], si
add ecx, edi
loc_7e9072:
mov dword ptr [eax + 016B4h], ecx
loc_7e9078:
dec ebp
cmp ebp, 0100h
jae short loc_7e908b
xor edx, edx
mov dl, byte ptr [ebp + unk_883d70]
jmp short loc_7e909a
loc_7e908b:
mov edx, ebp
shr edx, 7
xor ecx, ecx
mov cl, byte ptr [edx + unk_883e70]
mov edx, ecx
loc_7e909a:
mov ebx, dword ptr [esp + 024h]
mov ecx, dword ptr [eax + 016B4h]
xor edi, edi
mov esi, 010h
mov di, word ptr [ebx + edx*4 + 2]
mov dword ptr [esp + 01Ch], edx
sub esi, edi
cmp ecx, esi
jle short loc_7e9114
xor esi, esi
mov si, word ptr [ebx + edx*4]
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B1h]
inc edx
mov dword ptr [eax + 014h], edx
mov ecx, edx
mov edx, dword ptr [eax + 8]
mov byte ptr [ecx + edx*1], bl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
lea ecx, [edx + edi*1 - 010h]
mov edx, dword ptr [esp + 01Ch]
mov word ptr [eax + 016B0h], si
jmp short loc_7e9124
loc_7e9114:
mov si, word ptr [ebx + edx*4]
shl si, cl
or word ptr [eax + 016B0h], si
add ecx, edi
loc_7e9124:
mov ebx, dword ptr [esp + 020h]
mov dword ptr [eax + 016B4h], ecx
mov esi, dword ptr [edx*4 + unk_8837a0]
test esi, esi
je near ptr loc_7e91c0
mov ecx, dword ptr [edx*4 + unk_8840e8]
mov edx, 010h
sub ebp, ecx
mov ecx, dword ptr [eax + 016B4h]
sub edx, esi
cmp ecx, edx
jle short loc_7e91af
mov edx, ebp
mov dword ptr [esp + 01Ch], ebx
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + 8]
inc edx
mov dword ptr [eax + 014h], edx
mov edi, edx
mov dl, byte ptr [eax + 016B1h]
mov ebx, dword ptr [esp + 01Ch]
mov byte ptr [edi + ecx*1], dl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr bp, cl
lea ecx, [edx + esi*1 - 010h]
mov word ptr [eax + 016B0h], bp
jmp short loc_7e91ba
loc_7e91af:
shl ebp, cl
or word ptr [eax + 016B0h], bp
add ecx, esi
loc_7e91ba:
mov dword ptr [eax + 016B4h], ecx
loc_7e91c0:
mov edi, dword ptr [esp + 014h]
mov ecx, dword ptr [eax + 01698h]
cmp edi, ecx
jb near ptr loc_7e8e8f
loc_7e91d2:
mov ecx, dword ptr [eax + 016B4h]
xor edi, edi
mov di, word ptr [ebx + 0402h]
mov edx, 010h
sub edx, edi
cmp ecx, edx
jle short loc_7e924d
xor esi, esi
mov dword ptr [esp + 020h], ebx
mov si, word ptr [ebx + 0400h]
mov edx, esi
shl edx, cl
mov ecx, dword ptr [eax + 8]
or word ptr [eax + 016B0h], dx
mov edx, dword ptr [eax + 014h]
mov bl, byte ptr [eax + 016B0h]
mov byte ptr [ecx + edx*1], bl
mov edx, dword ptr [eax + 014h]
mov ecx, dword ptr [eax + 8]
inc edx
mov dword ptr [eax + 014h], edx
mov ebp, edx
mov dl, byte ptr [eax + 016B1h]
mov ebx, dword ptr [esp + 020h]
mov byte ptr [ecx + ebp*1], dl
mov ecx, dword ptr [eax + 014h]
mov edx, dword ptr [eax + 016B4h]
inc ecx
mov dword ptr [eax + 014h], ecx
mov cl, 010h
sub cl, dl
shr si, cl
lea ecx, [edx + edi*1 - 010h]
mov word ptr [eax + 016B0h], si
jmp short loc_7e9260
loc_7e924d:
mov dx, word ptr [ebx + 0400h]
shl dx, cl
or word ptr [eax + 016B0h], dx
add ecx, edi
loc_7e9260:
mov dword ptr [eax + 016B4h], ecx
xor ecx, ecx
mov cx, word ptr [ebx + 0402h]
pop edi
pop esi
pop ebp
mov dword ptr [eax + 016ACh], ecx
pop ebx
add esp, 8
ret
db 090h,090h,090h
.text ends
end
