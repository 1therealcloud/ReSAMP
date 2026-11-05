.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_81ea70
public loc_81eae3
public loc_81eb15
public loc_81ec41
public loc_81eca5
public loc_81ecaf
public loc_81ecba
public loc_81eccb
public loc_81ecd3
public loc_81ecdb
public loc_81ece3
public loc_81ece5
public loc_81ed07
public loc_81ed18
public loc_81ed83
public loc_81eda9
public loc_81edb0
.text segment byte public use32 'CODE'
sub_81ea70:
sub esp, 040h
push esi
mov esi, dword ptr [esp + 048h]
mov eax, esi
mov byte ptr [esp + 037h], 0
cdq
and edx, 3
mov byte ptr [esp + 036h], 0FFh
add eax, edx
mov byte ptr [esp + 035h], 0FFh
mov ecx, eax
mov eax, dword ptr [esp + 04Ch]
cdq
and edx, 3
mov byte ptr [esp + 034h], 0FFh
add eax, edx
mov edx, dword ptr [esp + 034h]
sar eax, 2
sar ecx, 2
test eax, eax
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 024h], edx
db 0Fh,08Eh,0EFh,02h,00h,00h ; jle 0x81eda9
push ebx
mov edx, esi
push ebp
mov ebp, dword ptr [esp + 05Ch]
mov esi, ecx
push edi
mov edi, dword ptr [esp + 05Ch]
mov dword ptr [esp + 020h], ebp
shl edx, 4
shl esi, 4
mov dword ptr [esp + 038h], edx
mov dword ptr [esp + 034h], esi
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 024h], eax
loc_81eae3:
test ecx, ecx
db 0Fh,08Eh,098h,02h,00h,00h ; jle 0x81ed83
mov eax, dword ptr [esp + 018h]
mov byte ptr [esp + 043h], 0FFh
mov byte ptr [esp + 04Bh], 0FFh
mov byte ptr [esp + 05Fh], 0FFh
mov byte ptr [esp + 062h], 0
mov byte ptr [esp + 061h], 0
mov byte ptr [esp + 060h], 0
mov dword ptr [esp + 010h], eax
mov dword ptr [esp + 01Ch], ecx
loc_81eb15:
mov eax, dword ptr [ebp + 8]
mov dword ptr [esp + 02Ch], ebp
add ebp, 8
mov ecx, eax
shr eax, 5
mov dl, byte ptr [ebp]
mov dword ptr [esp + 028h], ebp
shr ecx, 0Bh
shl al, 2
shl cl, 3
mov byte ptr [esp + 041h], al
mov eax, dword ptr [ebp + 2]
mov byte ptr [esp + 040h], cl
mov ecx, eax
shr ecx, 0Bh
shr eax, 5
shl dl, 3
shl cl, 3
shl al, 2
mov byte ptr [esp + 042h], dl
mov dl, byte ptr [ebp + 2]
mov byte ptr [esp + 048h], cl
mov ecx, dword ptr [esp + 040h]
mov byte ptr [esp + 049h], al
mov ax, word ptr [ebp]
shl dl, 3
and ecx, 0FFh
cmp ax, word ptr [ebp + 2]
mov byte ptr [esp + 04Ah], dl
jbe near ptr loc_81ec41
mov esi, dword ptr [esp + 048h]
mov eax, 055555556h
and esi, 0FFh
mov edi, dword ptr [esp + 041h]
mov ebp, dword ptr [esp + 049h]
and edi, 0FFh
lea edx, [esi + ecx*2]
and ebp, 0FFh
imul edx
mov eax, edx
mov ebx, dword ptr [esp + 042h]
shr eax, 01Fh
add edx, eax
mov eax, 055555556h
mov byte ptr [esp + 05Ch], dl
lea edx, [ebp + edi*2]
imul edx
mov eax, edx
and ebx, 0FFh
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [esp + 04Ah]
and eax, 0FFh
mov byte ptr [esp + 05Dh], dl
mov dword ptr [esp + 014h], eax
lea ecx, [ecx + esi*2]
lea edx, [eax + ebx*2]
mov eax, 055555556h
imul edx
mov eax, edx
lea edi, [edi + ebp*2]
shr eax, 01Fh
add edx, eax
mov eax, 055555556h
mov byte ptr [esp + 05Eh], dl
imul ecx
mov ecx, edx
mov eax, 055555556h
shr ecx, 01Fh
add edx, ecx
mov ecx, dword ptr [esp + 014h]
mov byte ptr [esp + 058h], dl
imul edi
mov eax, edx
lea ebx, [ebx + ecx*2]
shr eax, 01Fh
add edx, eax
mov eax, 055555556h
mov byte ptr [esp + 059h], dl
imul ebx
mov ebp, dword ptr [esp + 028h]
mov eax, edx
shr eax, 01Fh
add edx, eax
mov byte ptr [esp + 05Bh], 0FFh
mov byte ptr [esp + 05Ah], dl
jmp short loc_81eca5
loc_81ec41:
mov eax, dword ptr [esp + 048h]
mov byte ptr [esp + 058h], 0
and eax, 0FFh
mov byte ptr [esp + 059h], 0FFh
add eax, ecx
mov ecx, dword ptr [esp + 042h]
cdq
sub eax, edx
mov edx, dword ptr [esp + 041h]
sar eax, 1
mov byte ptr [esp + 05Ch], al
mov eax, dword ptr [esp + 049h]
and eax, 0FFh
and edx, 0FFh
add eax, edx
and ecx, 0FFh
cdq
sub eax, edx
mov byte ptr [esp + 05Ah], 0FFh
sar eax, 1
mov byte ptr [esp + 05Dh], al
mov eax, dword ptr [esp + 04Ah]
and eax, 0FFh
mov byte ptr [esp + 05Bh], 0
add eax, ecx
cdq
sub eax, edx
sar eax, 1
mov byte ptr [esp + 05Eh], al
loc_81eca5:
mov eax, dword ptr [esp + 010h]
mov ebx, dword ptr [esp + 058h]
xor esi, esi
loc_81ecaf:
xor edx, edx
mov edi, 4
mov dl, byte ptr [esi + ebp*1 + 4]
loc_81ecba:
mov ecx, edx
and ecx, 3
cmp ecx, 3
db 077h,021h ; ja 0x81ece5
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x81edb0]
dd offset loc_81edb0
loc_81eccb:
mov ecx, dword ptr [esp + 040h]
mov dword ptr [eax], ecx
jmp short loc_81ece5
loc_81ecd3:
mov ecx, dword ptr [esp + 048h]
mov dword ptr [eax], ecx
jmp short loc_81ece5
loc_81ecdb:
mov ecx, dword ptr [esp + 05Ch]
mov dword ptr [eax], ecx
jmp short loc_81ece5
loc_81ece3:
mov dword ptr [eax], ebx
loc_81ece5:
add eax, 4
shr edx, 2
dec edi
db 075h,0CCh ; jne 0x81ecba
mov edx, dword ptr [esp + 054h]
inc esi
lea ecx, [edx*4 - 010h]
add eax, ecx
cmp esi, 4
db 07Ch,0AEh ; jl 0x81ecaf
mov ecx, dword ptr [esp + 010h]
xor edi, edi
loc_81ed07:
mov eax, dword ptr [esp + 02Ch]
mov esi, 4
mov dx, word ptr [eax + edi*2]
mov dword ptr [esp + 014h], edx
loc_81ed18:
mov al, byte ptr [esp + 014h]
mov ebx, dword ptr [esp + 030h]
and al, 0Fh
add ecx, 4
mov dl, al
shl dl, 4
or al, dl
mov byte ptr [esp + 063h], al
mov eax, dword ptr [ecx - 4]
mov edx, dword ptr [esp + 060h]
and eax, ebx
shr word ptr [esp + 014h], 4
or eax, edx
dec esi
mov dword ptr [ecx - 4], eax
jne short loc_81ed18
mov edx, dword ptr [esp + 054h]
inc edi
lea eax, [edx*4 - 010h]
add ecx, eax
cmp edi, 4
jl short loc_81ed07
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 01Ch]
add edx, 010h
add ebp, 8
dec eax
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 01Ch], eax
db 0Fh,085h,09Eh,0FDh,0FFh,0FFh ; jne 0x81eb15
mov esi, dword ptr [esp + 034h]
mov edx, dword ptr [esp + 038h]
mov ecx, dword ptr [esp + 03Ch]
loc_81ed83:
mov ebp, dword ptr [esp + 020h]
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 024h]
add ebp, esi
add edi, edx
dec eax
mov dword ptr [esp + 020h], ebp
mov dword ptr [esp + 018h], edi
mov dword ptr [esp + 024h], eax
db 0Fh,085h,03Dh,0FDh,0FFh,0FFh ; jne 0x81eae3
pop edi
pop ebp
pop ebx
loc_81eda9:
pop esi
add esp, 040h
ret
mov edi, edi
loc_81edb0:
dd offset loc_81eccb
dd offset loc_81ecd3
dd offset loc_81ecdb
dd offset loc_81ece3
.text ends
end
