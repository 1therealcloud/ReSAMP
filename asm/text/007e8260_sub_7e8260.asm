.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7e86d0:near
public sub_7e8260
public loc_7e82a2
public loc_7e82d1
public loc_7e82d8
public loc_7e82dd
public loc_7e82e8
public loc_7e82f2
public loc_7e82f4
public loc_7e8336
public loc_7e8349
public loc_7e835e
public loc_7e836f
public loc_7e8373
public loc_7e83f5
public loc_7e83fd
public loc_7e84ce
public loc_7e84f4
public loc_7e851e
public loc_7e8551
public loc_7e8555
public loc_7e8585
public loc_7e8599
public loc_7e85a3
public loc_7e85ce
public loc_7e85e6
public loc_7e8630
public loc_7e8639
public loc_7e863d
public loc_7e864d
public loc_7e8658
public loc_7e867a
public loc_7e86a1
public loc_7e86b7
public loc_7e86bc
.text segment byte public use32 'CODE'
sub_7e8260:
sub esp, 044h
mov edx, dword ptr [esp + 04Ch]
push ebx
push ebp
push esi
mov eax, dword ptr [edx + 8]
mov esi, dword ptr [esp + 054h]
mov ebx, dword ptr [edx]
push edi
mov edi, dword ptr [eax]
mov ecx, dword ptr [eax + 0Ch]
or ebp, 0FFFFFFFFh
xor eax, eax
test ecx, ecx
mov dword ptr [esp + 030h], ebx
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 010h], ebp
mov dword ptr [esi + 01448h], 0
mov dword ptr [esi + 0144Ch], 023Dh
jle short loc_7e82dd
loc_7e82a2:
cmp word ptr [ebx + eax*4], 0
je short loc_7e82d1
mov ecx, dword ptr [esi + 01448h]
mov dword ptr [esp + 010h], eax
inc ecx
mov ebp, eax
mov dword ptr [esi + 01448h], ecx
mov dword ptr [esi + ecx*4 + 0B54h], eax
mov ecx, dword ptr [esp + 018h]
mov byte ptr [eax + esi*1 + 01450h], 0
jmp short loc_7e82d8
loc_7e82d1:
mov word ptr [ebx + eax*4 + 2], 0
loc_7e82d8:
inc eax
cmp eax, ecx
jl short loc_7e82a2
loc_7e82dd:
mov ecx, dword ptr [esi + 01448h]
cmp ecx, 2
jge short loc_7e8349
loc_7e82e8:
cmp ebp, 2
jge short loc_7e82f2
inc ebp
mov eax, ebp
jmp short loc_7e82f4
loc_7e82f2:
xor eax, eax
loc_7e82f4:
inc ecx
mov dword ptr [esi + 01448h], ecx
mov dword ptr [esi + ecx*4 + 0B54h], eax
mov word ptr [ebx + eax*4], 1
mov byte ptr [esi + eax*1 + 01450h], 0
mov edx, dword ptr [esi + 016A0h]
dec edx
test edi, edi
mov dword ptr [esi + 016A0h], edx
je short loc_7e8336
xor ecx, ecx
mov cx, word ptr [edi + eax*4 + 2]
mov eax, dword ptr [esi + 016A4h]
sub eax, ecx
mov dword ptr [esi + 016A4h], eax
loc_7e8336:
mov ecx, dword ptr [esi + 01448h]
cmp ecx, 2
jl short loc_7e82e8
mov edx, dword ptr [esp + 05Ch]
mov dword ptr [esp + 010h], ebp
loc_7e8349:
mov dword ptr [edx + 4], ebp
mov eax, dword ptr [esi + 01448h]
cdq
sub eax, edx
mov edi, eax
sar edi, 1
cmp edi, 1
jl short loc_7e836f
loc_7e835e:
push edi
push ebx
push esi
call near ptr sub_7e86d0
add esp, 0Ch
dec edi
cmp edi, 1
jge short loc_7e835e
loc_7e836f:
mov ebp, dword ptr [esp + 018h]
loc_7e8373:
mov eax, dword ptr [esi + 01448h]
mov edi, dword ptr [esi + 0B58h]
push 1
push ebx
mov edx, dword ptr [esi + eax*4 + 0B54h]
dec eax
push esi
mov dword ptr [esi + 0B58h], edx
mov dword ptr [esi + 01448h], eax
call near ptr sub_7e86d0
mov edx, dword ptr [esi + 0144Ch]
mov eax, dword ptr [esi + 0B58h]
add esp, 0Ch
dec edx
mov ecx, edx
mov dword ptr [esi + 0144Ch], edx
mov dword ptr [esi + ecx*4 + 0B54h], edi
mov ecx, dword ptr [esi + 0144Ch]
dec ecx
mov dword ptr [esi + 0144Ch], ecx
mov dword ptr [esi + ecx*4 + 0B54h], eax
mov cx, word ptr [ebx + eax*4]
add cx, word ptr [ebx + edi*4]
mov word ptr [ebx + ebp*4], cx
mov cl, byte ptr [esi + edi*1 + 01450h]
mov dl, byte ptr [esi + eax*1 + 01450h]
db 03Ah,0CAh ; cmp cl, dl
jb short loc_7e83f5
and ecx, 0FFh
jmp short loc_7e83fd
loc_7e83f5:
and edx, 0FFh
mov ecx, edx
loc_7e83fd:
inc cl
push 1
mov byte ptr [esi + ebp*1 + 01450h], cl
mov word ptr [ebx + eax*4 + 2], bp
mov word ptr [ebx + edi*4 + 2], bp
push ebx
mov dword ptr [esi + 0B58h], ebp
push esi
inc ebp
call near ptr sub_7e86d0
mov eax, dword ptr [esi + 01448h]
add esp, 0Ch
cmp eax, 2
jge near ptr loc_7e8373
mov ebx, dword ptr [esi + 0144Ch]
mov edx, dword ptr [esi + 0B58h]
dec ebx
lea edi, [esi + 0B34h]
mov eax, ebx
mov dword ptr [esi + 0144Ch], ebx
mov dword ptr [esp + 02Ch], edi
xor ebp, ebp
mov dword ptr [esi + eax*4 + 0B54h], edx
mov eax, dword ptr [esp + 05Ch]
mov dword ptr [esp + 05Ch], ebp
mov ebx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 010h]
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 014h], eax
mov ecx, 8
xor eax, eax
rep stosd
mov ecx, dword ptr [esi + 0144Ch]
mov eax, dword ptr [esi + ecx*4 + 0B54h]
mov word ptr [ebx + eax*4 + 2], bp
mov eax, dword ptr [esi + 0144Ch]
inc eax
cmp eax, 023Dh
jge near ptr loc_7e864d
lea ecx, [esi + eax*4 + 0B54h]
mov dword ptr [esp + 058h], ecx
mov ecx, 023Dh
sub ecx, eax
add eax, ecx
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 018h], eax
loc_7e84ce:
mov eax, dword ptr [esp + 058h]
xor edi, edi
mov ecx, dword ptr [eax]
xor eax, eax
mov ax, word ptr [ebx + ecx*4 + 2]
mov di, word ptr [ebx + eax*4 + 2]
mov eax, edi
mov edi, dword ptr [esp + 014h]
inc eax
cmp eax, edi
jle short loc_7e84f4
inc ebp
mov eax, edi
mov dword ptr [esp + 05Ch], ebp
loc_7e84f4:
mov edi, dword ptr [esp + 020h]
mov word ptr [ebx + ecx*4 + 2], ax
cmp ecx, edi
jg short loc_7e8555
mov edi, dword ptr [esp + 024h]
inc word ptr [esi + eax*2 + 0B34h]
xor ebp, ebp
cmp ecx, edi
jl short loc_7e851e
mov ebp, ecx
sub ebp, edi
mov edi, dword ptr [esp + 028h]
mov ebp, dword ptr [edi + ebp*4]
loc_7e851e:
mov di, word ptr [ebx + ecx*4]
add eax, ebp
and edi, 0FFFFh
imul eax, edi
add dword ptr [esi + 016A0h], eax
test edx, edx
je short loc_7e8551
xor eax, eax
mov ax, word ptr [edx + ecx*4 + 2]
mov ecx, dword ptr [esi + 016A4h]
add eax, ebp
imul eax, edi
add ecx, eax
mov dword ptr [esi + 016A4h], ecx
loc_7e8551:
mov ebp, dword ptr [esp + 05Ch]
loc_7e8555:
mov ecx, dword ptr [esp + 058h]
mov eax, dword ptr [esp + 01Ch]
add ecx, 4
dec eax
mov dword ptr [esp + 058h], ecx
mov dword ptr [esp + 01Ch], eax
jne near ptr loc_7e84ce
test ebp, ebp
je near ptr loc_7e864d
mov eax, dword ptr [esp + 014h]
lea edx, [eax - 1]
lea edi, [esi + eax*2 + 0B34h]
loc_7e8585:
mov eax, edx
cmp word ptr [esi + eax*2 + 0B34h], 0
lea ecx, [esi + eax*2 + 0B34h]
jne short loc_7e85a3
loc_7e8599:
sub ecx, 2
dec eax
cmp word ptr [ecx], 0
je short loc_7e8599
loc_7e85a3:
dec word ptr [esi + eax*2 + 0B34h]
add word ptr [esi + eax*2 + 0B36h], 2
dec word ptr [edi]
sub ebp, 2
test ebp, ebp
jg short loc_7e8585
mov edx, dword ptr [esp + 014h]
test edx, edx
je near ptr loc_7e864d
mov dword ptr [esp + 058h], edi
loc_7e85ce:
xor eax, eax
mov ax, word ptr [edi]
test eax, eax
mov dword ptr [esp + 05Ch], eax
je short loc_7e863d
mov ecx, dword ptr [esp + 018h]
lea ebp, [esi + ecx*4 + 0B54h]
loc_7e85e6:
mov edi, dword ptr [esp + 018h]
mov ecx, dword ptr [ebp - 4]
dec edi
sub ebp, 4
mov dword ptr [esp + 018h], edi
mov edi, dword ptr [esp + 020h]
cmp ecx, edi
mov dword ptr [esp + 028h], ebp
jg short loc_7e8639
lea edi, [ebx + ecx*4 + 2]
xor eax, eax
mov ax, word ptr [edi]
cmp eax, edx
je short loc_7e8630
mov ebp, edx
sub ebp, eax
xor eax, eax
mov ax, word ptr [ebx + ecx*4]
imul ebp, eax
mov eax, dword ptr [esi + 016A0h]
add eax, ebp
mov ebp, dword ptr [esp + 028h]
mov dword ptr [esi + 016A0h], eax
mov word ptr [edi], dx
loc_7e8630:
mov eax, dword ptr [esp + 05Ch]
dec eax
mov dword ptr [esp + 05Ch], eax
loc_7e8639:
test eax, eax
jne short loc_7e85e6
loc_7e863d:
mov edi, dword ptr [esp + 058h]
dec edx
sub edi, 2
test edx, edx
mov dword ptr [esp + 058h], edi
jne short loc_7e85ce
loc_7e864d:
mov edx, dword ptr [esp + 02Ch]
xor eax, eax
mov ecx, 1
loc_7e8658:
mov si, word ptr [edx]
add edx, 2
add si, ax
add esi, esi
inc ecx
mov eax, esi
cmp ecx, 0Fh
mov word ptr [esp + ecx*2 + 032h], ax
jle short loc_7e8658
mov ebp, dword ptr [esp + 010h]
xor edi, edi
test ebp, ebp
jl short loc_7e86bc
loc_7e867a:
mov ebx, dword ptr [esp + 030h]
xor eax, eax
mov ax, word ptr [ebx + edi*4 + 2]
test eax, eax
je short loc_7e86b7
mov si, word ptr [esp + eax*2 + 034h]
lea ecx, [esp + eax*2 + 034h]
mov edx, eax
mov eax, esi
and eax, 0FFFFh
inc esi
mov word ptr [ecx], si
xor ecx, ecx
loc_7e86a1:
mov esi, eax
and esi, 1
or ecx, esi
shr eax, 1
add ecx, ecx
dec edx
test edx, edx
jg short loc_7e86a1
shr ecx, 1
mov word ptr [ebx + edi*4], cx
loc_7e86b7:
inc edi
cmp edi, ebp
jle short loc_7e867a
loc_7e86bc:
pop edi
pop esi
pop ebp
pop ebx
add esp, 044h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
