.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_81e720
public loc_81e774
public loc_81e79b
public loc_81e8c1
public loc_81e8d0
public loc_81e8e5
public loc_81e951
public loc_81e95c
public loc_81e96d
public loc_81e973
public loc_81e979
public loc_81e97f
public loc_81e988
public loc_81e98a
public loc_81e9ac
public loc_81e9b4
public loc_81e9bc
public loc_81e9c0
public loc_81e9c2
public loc_81e9ea
public loc_81ea13
public loc_81ea49
public loc_81ea50
public loc_81ea60
.text segment byte public use32 'CODE'
sub_81e720:
sub esp, 034h
push esi
mov esi, dword ptr [esp + 03Ch]
mov eax, esi
cdq
and edx, 3
add eax, edx
mov ecx, eax
mov eax, dword ptr [esp + 040h]
cdq
and edx, 3
add eax, edx
xor edx, edx
sar eax, 2
sar ecx, 2
test eax, eax
mov dword ptr [esp + 020h], ecx
mov dword ptr [esp + 0Ch], edx
db 0Fh,08Eh,0F5h,02h,00h,00h ; jle 0x81ea49
mov edx, esi
mov esi, dword ptr [esp + 044h]
push ebx
mov ebx, dword ptr [esp + 04Ch]
shl edx, 4
push ebp
push edi
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 020h], ebx
mov dword ptr [esp + 024h], eax
loc_81e774:
test ecx, ecx
mov dword ptr [esp + 010h], ebx
db 0Fh,08Eh,093h,02h,00h,00h ; jle 0x81ea13
mov eax, dword ptr [esp + 014h]
mov byte ptr [esp + 037h], 0FFh
mov byte ptr [esp + 03Fh], 0FFh
mov byte ptr [esp + 053h], 0FFh
mov dword ptr [esp + 054h], eax
mov dword ptr [esp + 01Ch], ecx
loc_81e79b:
mov eax, dword ptr [ebx]
mov dl, byte ptr [ebx]
mov ecx, eax
shr eax, 5
shr ecx, 0Bh
shl al, 2
shl cl, 3
mov byte ptr [esp + 035h], al
mov eax, dword ptr [ebx + 2]
mov byte ptr [esp + 034h], cl
mov ecx, eax
shr ecx, 0Bh
shr eax, 5
shl dl, 3
shl cl, 3
shl al, 2
mov byte ptr [esp + 036h], dl
mov dl, byte ptr [ebx + 2]
mov byte ptr [esp + 03Ch], cl
mov ecx, dword ptr [esp + 034h]
mov byte ptr [esp + 03Dh], al
mov ax, word ptr [ebx]
shl dl, 3
and ecx, 0FFh
cmp ax, word ptr [ebx + 2]
mov byte ptr [esp + 03Eh], dl
db 0Fh,086h,0EFh,00h,00h,00h ; jbe 0x81e8e5
mov esi, dword ptr [esp + 03Ch]
mov eax, 055555556h
and esi, 0FFh
mov edi, dword ptr [esp + 035h]
mov ebp, dword ptr [esp + 03Dh]
and edi, 0FFh
lea edx, [esi + ecx*2]
and ebp, 0FFh
imul edx
mov eax, edx
mov ebx, dword ptr [esp + 036h]
shr eax, 01Fh
add edx, eax
mov eax, 055555556h
mov byte ptr [esp + 050h], dl
lea edx, [ebp + edi*2]
imul edx
mov eax, edx
and ebx, 0FFh
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [esp + 03Eh]
and eax, 0FFh
mov byte ptr [esp + 051h], dl
mov dword ptr [esp + 028h], eax
lea ecx, [ecx + esi*2]
lea edx, [eax + ebx*2]
mov eax, 055555556h
imul edx
mov eax, edx
lea edi, [edi + ebp*2]
shr eax, 01Fh
add edx, eax
mov eax, 055555556h
mov byte ptr [esp + 052h], dl
imul ecx
mov ecx, edx
mov eax, 055555556h
shr ecx, 01Fh
add edx, ecx
mov ecx, dword ptr [esp + 028h]
mov byte ptr [esp + 04Ch], dl
imul edi
mov eax, edx
lea ebx, [ebx + ecx*2]
shr eax, 01Fh
add edx, eax
mov eax, 055555556h
mov byte ptr [esp + 04Dh], dl
imul ebx
mov ebp, dword ptr [esp + 050h]
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [esp + 054h]
mov byte ptr [esp + 04Eh], dl
mov byte ptr [esp + 04Fh], 0FFh
mov ebx, dword ptr [esp + 04Ch]
xor esi, esi
loc_81e8c1:
mov ecx, dword ptr [esp + 010h]
xor edx, edx
mov edi, 4
mov dl, byte ptr [ecx + esi*1 + 4]
loc_81e8d0:
mov ecx, edx
and ecx, 3
cmp ecx, 3
db 0Fh,087h,0E4h,00h,00h,00h ; ja 0x81e9c2
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x81ea50]
dd offset loc_81ea50
loc_81e8e5:
mov eax, dword ptr [esp + 03Ch]
xor edi, edi
and eax, 0FFh
mov byte ptr [esp + 04Ch], 0
add eax, ecx
mov ecx, dword ptr [esp + 036h]
cdq
sub eax, edx
mov edx, dword ptr [esp + 035h]
sar eax, 1
mov byte ptr [esp + 050h], al
mov eax, dword ptr [esp + 03Dh]
and eax, 0FFh
and edx, 0FFh
add eax, edx
and ecx, 0FFh
cdq
sub eax, edx
mov byte ptr [esp + 04Dh], 0
sar eax, 1
mov byte ptr [esp + 051h], al
mov eax, dword ptr [esp + 03Eh]
and eax, 0FFh
mov byte ptr [esp + 04Eh], 0
add eax, ecx
mov byte ptr [esp + 04Fh], 0
cdq
sub eax, edx
sar eax, 1
mov byte ptr [esp + 052h], al
mov eax, dword ptr [esp + 054h]
xor esi, esi
loc_81e951:
xor edx, edx
mov ebp, 4
mov dl, byte ptr [ebx + esi*1 + 4]
loc_81e95c:
mov ecx, edx
and ecx, 3
cmp ecx, 3
db 077h,024h ; ja 0x81e98a
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x81ea60]
dd offset loc_81ea60
loc_81e96d:
mov ecx, dword ptr [esp + 034h]
jmp short loc_81e988
loc_81e973:
mov ecx, dword ptr [esp + 03Ch]
jmp short loc_81e988
loc_81e979:
mov ecx, dword ptr [esp + 050h]
jmp short loc_81e988
loc_81e97f:
mov ecx, dword ptr [esp + 04Ch]
mov edi, 1
loc_81e988:
mov dword ptr [eax], ecx
loc_81e98a:
add eax, 4
shr edx, 2
dec ebp
db 075h,0C9h ; jne 0x81e95c
mov edx, dword ptr [esp + 048h]
inc esi
lea ecx, [edx*4 - 010h]
add eax, ecx
cmp esi, 4
db 07Ch,0ABh ; jl 0x81e951
or dword ptr [esp + 018h], edi
jmp short loc_81e9ea
loc_81e9ac:
mov ecx, dword ptr [esp + 034h]
mov dword ptr [eax], ecx
jmp short loc_81e9c2
loc_81e9b4:
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax], ecx
jmp short loc_81e9c2
loc_81e9bc:
mov dword ptr [eax], ebp
jmp short loc_81e9c2
loc_81e9c0:
mov dword ptr [eax], ebx
loc_81e9c2:
add eax, 4
shr edx, 2
dec edi
db 0Fh,085h,01h,0FFh,0FFh,0FFh ; jne 0x81e8d0
mov edx, dword ptr [esp + 048h]
inc esi
lea ecx, [edx*4 - 010h]
add eax, ecx
cmp esi, 4
db 0Fh,08Ch,0DBh,0FEh,0FFh,0FFh ; jl 0x81e8c1
mov ebx, dword ptr [esp + 010h]
loc_81e9ea:
mov edx, dword ptr [esp + 054h]
mov eax, dword ptr [esp + 01Ch]
add edx, 010h
add ebx, 8
dec eax
mov dword ptr [esp + 054h], edx
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 01Ch], eax
db 0Fh,085h,090h,0FDh,0FFh,0FFh ; jne 0x81e79b
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 030h]
loc_81ea13:
mov ebx, dword ptr [esp + 020h]
mov esi, dword ptr [esp + 014h]
lea eax, [ecx*8]
add esi, edx
add ebx, eax
mov eax, dword ptr [esp + 024h]
dec eax
mov dword ptr [esp + 020h], ebx
mov dword ptr [esp + 014h], esi
mov dword ptr [esp + 024h], eax
db 0Fh,085h,037h,0FDh,0FFh,0FFh ; jne 0x81e774
mov eax, dword ptr [esp + 018h]
pop edi
pop ebp
pop ebx
pop esi
add esp, 034h
ret
loc_81ea49:
mov eax, edx
pop esi
add esp, 034h
ret
loc_81ea50:
dd offset loc_81e9ac
dd offset loc_81e9b4
dd offset loc_81e9bc
dd offset loc_81e9c0
loc_81ea60:
dd offset loc_81e96d
dd offset loc_81e973
dd offset loc_81e979
dd offset loc_81e97f
.text ends
end
