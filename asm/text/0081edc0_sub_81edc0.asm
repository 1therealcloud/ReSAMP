.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_81f0c0:near
public sub_81edc0
public loc_81ee33
public loc_81ee56
public loc_81ef80
public loc_81efe4
public loc_81efee
public loc_81eff9
public loc_81f00a
public loc_81f012
public loc_81f01a
public loc_81f022
public loc_81f024
public loc_81f07f
public loc_81f0a5
public loc_81f0ac
.text segment byte public use32 'CODE'
sub_81edc0:
sub esp, 03Ch
push esi
mov esi, dword ptr [esp + 044h]
mov eax, esi
mov byte ptr [esp + 033h], 0
cdq
and edx, 3
mov byte ptr [esp + 032h], 0FFh
add eax, edx
mov byte ptr [esp + 031h], 0FFh
mov ecx, eax
mov eax, dword ptr [esp + 048h]
cdq
and edx, 3
mov byte ptr [esp + 030h], 0FFh
add eax, edx
mov edx, dword ptr [esp + 030h]
sar eax, 2
sar ecx, 2
test eax, eax
mov dword ptr [esp + 02Ch], ecx
mov dword ptr [esp + 01Ch], edx
db 0Fh,08Eh,09Bh,02h,00h,00h ; jle 0x81f0a5
push ebx
push ebp
mov edx, esi
mov esi, dword ptr [esp + 054h]
push edi
mov edi, ecx
shl edx, 4
mov dword ptr [esp + 010h], esi
mov esi, dword ptr [esp + 05Ch]
shl edi, 4
mov dword ptr [esp + 034h], edx
mov dword ptr [esp + 030h], edi
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 01Ch], eax
loc_81ee33:
test ecx, ecx
db 0Fh,08Eh,044h,02h,00h,00h ; jle 0x81f07f
mov eax, dword ptr [esp + 010h]
mov byte ptr [esp + 03Fh], 0FFh
mov byte ptr [esp + 047h], 0FFh
mov byte ptr [esp + 05Bh], 0FFh
mov dword ptr [esp + 05Ch], eax
mov dword ptr [esp + 014h], ecx
loc_81ee56:
mov eax, dword ptr [esi + 8]
mov dword ptr [esp + 02Ch], esi
add esi, 8
mov ecx, eax
shr eax, 5
mov dl, byte ptr [esi]
mov dword ptr [esp + 024h], esi
shr ecx, 0Bh
shl al, 2
shl cl, 3
mov byte ptr [esp + 03Dh], al
mov eax, dword ptr [esi + 2]
mov byte ptr [esp + 03Ch], cl
mov ecx, eax
shr ecx, 0Bh
shr eax, 5
shl dl, 3
shl cl, 3
shl al, 2
mov byte ptr [esp + 03Eh], dl
mov dl, byte ptr [esi + 2]
mov byte ptr [esp + 044h], cl
mov ecx, dword ptr [esp + 03Ch]
mov byte ptr [esp + 045h], al
mov ax, word ptr [esi]
shl dl, 3
and ecx, 0FFh
cmp ax, word ptr [esi + 2]
mov byte ptr [esp + 046h], dl
jbe near ptr loc_81ef80
mov esi, dword ptr [esp + 044h]
mov eax, 055555556h
and esi, 0FFh
mov edi, dword ptr [esp + 03Dh]
mov ebp, dword ptr [esp + 045h]
and edi, 0FFh
lea edx, [esi + ecx*2]
and ebp, 0FFh
imul edx
mov eax, edx
mov ebx, dword ptr [esp + 03Eh]
shr eax, 01Fh
add edx, eax
mov eax, 055555556h
mov byte ptr [esp + 058h], dl
lea edx, [ebp + edi*2]
imul edx
mov eax, edx
and ebx, 0FFh
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [esp + 046h]
and eax, 0FFh
mov byte ptr [esp + 059h], dl
mov dword ptr [esp + 020h], eax
lea ecx, [ecx + esi*2]
lea edx, [eax + ebx*2]
mov eax, 055555556h
imul edx
mov eax, edx
lea edi, [edi + ebp*2]
shr eax, 01Fh
add edx, eax
mov eax, 055555556h
mov byte ptr [esp + 05Ah], dl
imul ecx
mov ecx, edx
mov eax, 055555556h
shr ecx, 01Fh
add edx, ecx
mov ecx, dword ptr [esp + 020h]
mov byte ptr [esp + 054h], dl
imul edi
mov eax, edx
lea ebx, [ebx + ecx*2]
shr eax, 01Fh
add edx, eax
mov eax, 055555556h
mov byte ptr [esp + 055h], dl
imul ebx
mov esi, dword ptr [esp + 024h]
mov eax, edx
shr eax, 01Fh
add edx, eax
mov byte ptr [esp + 057h], 0FFh
mov byte ptr [esp + 056h], dl
jmp short loc_81efe4
loc_81ef80:
mov eax, dword ptr [esp + 044h]
mov byte ptr [esp + 054h], 0
and eax, 0FFh
mov byte ptr [esp + 055h], 0FFh
add eax, ecx
mov ecx, dword ptr [esp + 03Eh]
cdq
sub eax, edx
mov edx, dword ptr [esp + 03Dh]
sar eax, 1
mov byte ptr [esp + 058h], al
mov eax, dword ptr [esp + 045h]
and eax, 0FFh
and edx, 0FFh
add eax, edx
and ecx, 0FFh
cdq
sub eax, edx
mov byte ptr [esp + 056h], 0FFh
sar eax, 1
mov byte ptr [esp + 059h], al
mov eax, dword ptr [esp + 046h]
and eax, 0FFh
mov byte ptr [esp + 057h], 0
add eax, ecx
cdq
sub eax, edx
sar eax, 1
mov byte ptr [esp + 05Ah], al
loc_81efe4:
mov eax, dword ptr [esp + 05Ch]
mov ebp, dword ptr [esp + 054h]
xor edi, edi
loc_81efee:
xor edx, edx
mov ebx, 4
mov dl, byte ptr [esi + edi*1 + 4]
loc_81eff9:
mov ecx, edx
and ecx, 3
cmp ecx, 3
db 077h,021h ; ja 0x81f024
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x81f0ac]
dd offset loc_81f0ac
loc_81f00a:
mov ecx, dword ptr [esp + 03Ch]
mov dword ptr [eax], ecx
jmp short loc_81f024
loc_81f012:
mov ecx, dword ptr [esp + 044h]
mov dword ptr [eax], ecx
jmp short loc_81f024
loc_81f01a:
mov ecx, dword ptr [esp + 058h]
mov dword ptr [eax], ecx
jmp short loc_81f024
loc_81f022:
mov dword ptr [eax], ebp
loc_81f024:
add eax, 4
shr edx, 2
dec ebx
db 075h,0CCh ; jne 0x81eff9
mov edx, dword ptr [esp + 050h]
inc edi
lea ecx, [edx*4 - 010h]
add eax, ecx
cmp edi, 4
db 07Ch,0AEh ; jl 0x81efee
mov eax, dword ptr [esp + 028h]
mov edi, dword ptr [esp + 05Ch]
mov ecx, edx
mov edx, dword ptr [esp + 02Ch]
push eax
push ecx
push edx
push edi
call near ptr sub_81f0c0
mov eax, dword ptr [esp + 024h]
add esp, 010h
add edi, 010h
add esi, 8
dec eax
mov dword ptr [esp + 05Ch], edi
mov dword ptr [esp + 014h], eax
db 0Fh,085h,0E3h,0FDh,0FFh,0FFh ; jne 0x81ee56
mov edi, dword ptr [esp + 030h]
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 038h]
loc_81f07f:
mov esi, dword ptr [esp + 018h]
mov ebx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
add esi, edi
add ebx, edx
dec eax
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 010h], ebx
mov dword ptr [esp + 01Ch], eax
db 0Fh,085h,091h,0FDh,0FFh,0FFh ; jne 0x81ee33
pop edi
pop ebp
pop ebx
loc_81f0a5:
pop esi
add esp, 03Ch
ret
mov edi, edi
loc_81f0ac:
dd offset loc_81f00a
dd offset loc_81f012
dd offset loc_81f01a
dd offset loc_81f022
nop
nop
nop
nop
.text ends
end
