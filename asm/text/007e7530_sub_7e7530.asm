.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7d61a0:near
extern sub_7debd0:near
extern sub_7decf0:near
extern unk_88318c:byte
extern unk_8831a8:byte
extern unk_8831c4:byte
extern unk_8831e0:byte
public sub_7e7530
public loc_7e757c
public loc_7e7588
public loc_7e75ca
public loc_7e75e8
public loc_7e760d
public loc_7e7637
public loc_7e7645
public loc_7e7653
public loc_7e7677
public loc_7e7693
public loc_7e76a8
public loc_7e76bc
public loc_7e76be
public loc_7e76d1
public loc_7e76f6
public loc_7e7707
public loc_7e7718
public loc_7e7733
.text segment byte public use32 'CODE'
sub_7e7530:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
push edi
push esi
mov dword ptr [esi + 078h], 0
call near ptr sub_7d61a0
mov al, byte ptr [esi + 0123h]
add esp, 4
test al, al
je short loc_7e75ca
test byte ptr [esi + 070h], 2
jne short loc_7e757c
mov eax, dword ptr [esi + 0CCh]
mov ecx, dword ptr ds:[unk_8831c4]
sub eax, ecx
mov ecx, dword ptr ds:[unk_8831e0]
xor edx, edx
lea eax, [eax + ecx*1 - 1]
div ecx
mov dword ptr [esi + 0D0h], eax
jmp short loc_7e7588
loc_7e757c:
mov ecx, dword ptr [esi + 0CCh]
mov dword ptr [esi + 0D0h], ecx
loc_7e7588:
mov ebp, dword ptr [esi + 0C8h]
xor eax, eax
mov al, byte ptr [esi + 0124h]
mov edx, ebp
shl eax, 2
mov ebx, dword ptr [eax + unk_88318c]
mov ecx, dword ptr [eax + unk_8831a8]
sub edx, ebx
lea eax, [edx + ecx*1 - 1]
xor edx, edx
div ecx
xor ecx, ecx
mov cl, byte ptr [esi + 0129h]
imul ecx, eax
add ecx, 7
mov dword ptr [esi + 0E0h], eax
shr ecx, 3
jmp short loc_7e75e8
loc_7e75ca:
mov eax, dword ptr [esi + 0CCh]
mov ebp, dword ptr [esi + 0C8h]
mov ecx, dword ptr [esi + 0D8h]
mov dword ptr [esi + 0D0h], eax
mov dword ptr [esi + 0E0h], ebp
loc_7e75e8:
mov ebx, dword ptr [esi + 070h]
inc ecx
xor eax, eax
mov dword ptr [esi + 0DCh], ecx
mov al, byte ptr [esi + 0129h]
test bl, 4
je short loc_7e760d
cmp byte ptr [esi + 0127h], 8
jae short loc_7e760d
mov eax, 8
loc_7e760d:
mov edi, ebx
and edi, 01000h
je short loc_7e7677
mov cl, byte ptr [esi + 0126h]
cmp cl, 3
jne short loc_7e7637
xor eax, eax
cmp word ptr [esi + 011Ah], ax
setne al
lea eax, [eax*8 + 018h]
jmp short loc_7e7677
loc_7e7637:
test cl, cl
jne short loc_7e7653
cmp eax, 8
jge short loc_7e7645
mov eax, 8
loc_7e7645:
cmp word ptr [esi + 011Ah], 0
je short loc_7e7677
add eax, eax
jmp short loc_7e7677
loc_7e7653:
cmp cl, 2
jne short loc_7e7677
cmp word ptr [esi + 011Ah], 0
je short loc_7e7677
lea ecx, [eax*4]
mov eax, 055555556h
imul ecx
mov eax, edx
shr edx, 01Fh
add eax, edx
loc_7e7677:
mov edx, ebx
and edx, 08000h
je short loc_7e76be
mov cl, byte ptr [esi + 0126h]
cmp cl, 3
jne short loc_7e7693
mov eax, 020h
jmp short loc_7e76be
loc_7e7693:
test cl, cl
jne short loc_7e76a8
xor ecx, ecx
cmp eax, 8
setg cl
dec ecx
and ecx, 0FFFFFFF0h
add ecx, 020h
jmp short loc_7e76bc
loc_7e76a8:
cmp cl, 2
jne short loc_7e76be
xor ecx, ecx
cmp eax, 020h
setg cl
dec ecx
and ecx, 0FFFFFFE0h
add ecx, 040h
loc_7e76bc:
mov eax, ecx
loc_7e76be:
test bh, 040h
je short loc_7e7718
cmp word ptr [esi + 011Ah], 0
je short loc_7e76d1
test edi, edi
jne short loc_7e7707
loc_7e76d1:
test edx, edx
jne short loc_7e7707
mov cl, byte ptr [esi + 0126h]
cmp cl, 4
je short loc_7e7707
cmp eax, 8
jg short loc_7e76f6
xor eax, eax
cmp cl, 6
sete al
lea eax, [eax*8 + 018h]
jmp short loc_7e7718
loc_7e76f6:
sub cl, 6
neg cl
sbb ecx, ecx
and ecx, 0FFFFFFF0h
add ecx, 040h
mov eax, ecx
jmp short loc_7e7718
loc_7e7707:
xor edx, edx
cmp eax, 010h
setg dl
dec edx
and edx, 0FFFFFFE0h
add edx, 040h
mov eax, edx
loc_7e7718:
test ebx, 0100000h
je short loc_7e7733
xor ecx, ecx
xor edx, edx
mov cl, byte ptr [esi + 065h]
mov dl, byte ptr [esi + 064h]
imul ecx, edx
cmp ecx, eax
jle short loc_7e7733
mov eax, ecx
loc_7e7733:
add ebp, 7
and ebp, 0FFFFFFF8h
imul ebp, eax
add ebp, 7
add eax, 7
shr ebp, 3
sar eax, 3
lea eax, [eax + ebp*1 + 1]
push eax
push esi
call near ptr sub_7debd0
mov dword ptr [esi + 0ECh], eax
mov eax, dword ptr [esi + 0D8h]
inc eax
push eax
push esi
call near ptr sub_7debd0
mov ecx, dword ptr [esi + 0D8h]
mov dword ptr [esi + 0E8h], eax
inc ecx
push ecx
push 0
push eax
push esi
call near ptr sub_7decf0
mov eax, dword ptr [esi + 06Ch]
add esp, 020h
or al, 040h
mov dword ptr [esi + 06Ch], eax
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h
.text ends
end
