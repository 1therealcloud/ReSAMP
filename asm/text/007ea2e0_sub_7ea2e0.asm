.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInvalidDistanc:byte
extern aInvalidLiteral:byte
extern sub_7eb120:near
extern sub_7eb260:near
extern unk_8e21b8:byte
public sub_7ea2e0
public loc_7ea318
public loc_7ea31d
public loc_7ea321
public loc_7ea333
public loc_7ea3b8
public loc_7ea3bd
public loc_7ea3dc
public loc_7ea3f4
public loc_7ea3ff
public loc_7ea437
public loc_7ea48a
public loc_7ea4ae
public loc_7ea4b3
public loc_7ea4d0
public loc_7ea4e8
public loc_7ea4f3
public loc_7ea52b
public loc_7ea569
public loc_7ea574
public loc_7ea5ac
public loc_7ea608
public loc_7ea629
public loc_7ea634
public loc_7ea66c
public loc_7ea69c
public loc_7ea6c5
public loc_7ea6cd
public loc_7ea6dc
public loc_7ea708
public loc_7ea70e
public loc_7ea716
public loc_7ea73d
public loc_7ea742
public loc_7ea763
public loc_7ea769
public loc_7ea76d
public loc_7ea779
public loc_7ea77d
public loc_7ea7b1
public loc_7ea7be
public loc_7ea7c9
public loc_7ea7f5
public loc_7ea7fb
public loc_7ea803
public loc_7ea82a
public loc_7ea82f
public loc_7ea850
public loc_7ea856
public loc_7ea85a
public loc_7ea862
public loc_7ea866
public loc_7ea884
public loc_7ea898
public loc_7ea8d3
public loc_7ea8fc
public loc_7ea90e
public loc_7ea94c
public loc_7ea956
public loc_7ea95a
public loc_7ea97d
public loc_7ea97f
public loc_7ea99e
public loc_7ea9b8
.text segment byte public use32 'CODE'
sub_7ea2e0:
sub esp, 010h
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edi, dword ptr [esp + 028h]
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr [esi + 4]
mov ecx, dword ptr [edi + 4]
mov ebp, dword ptr [edi]
mov ebx, dword ptr [esi + 01Ch]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [esi + 030h]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esi + 034h]
mov dword ptr [esp + 010h], eax
cmp edx, ecx
jae short loc_7ea318
sub ecx, edx
dec ecx
jmp short loc_7ea31d
loc_7ea318:
mov ecx, dword ptr [esi + 02Ch]
sub ecx, edx
loc_7ea31d:
mov dword ptr [esp + 014h], ecx
loc_7ea321:
mov ecx, dword ptr [eax]
cmp ecx, 9
db 0Fh,087h,051h,06h,00h,00h ; ja 0x7ea97d
db 0FFh,024h,08Dh ; jmp dword ptr [ecx*4 + 0x7ea9b8]
dd offset loc_7ea9b8
loc_7ea333:
cmp dword ptr [esp + 014h], 0102h
jb near ptr loc_7ea3dc
cmp dword ptr [esp + 028h], 0Ah
jb near ptr loc_7ea3dc
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 01Ch], ebx
mov ebx, dword ptr [edi]
mov eax, ebp
mov dword ptr [edi + 4], ecx
mov ecx, dword ptr [edi + 8]
sub eax, ebx
mov dword ptr [edi], ebp
add ecx, eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [edi + 8], ecx
mov dword ptr [esi + 034h], edx
mov ecx, dword ptr [eax + 018h]
mov edx, dword ptr [eax + 014h]
push edi
push esi
push ecx
push edx
xor ecx, ecx
xor edx, edx
mov cl, byte ptr [eax + 011h]
mov dl, byte ptr [eax + 010h]
push ecx
push edx
call near ptr sub_7eb260
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [esi + 020h]
mov ebp, dword ptr [edi]
mov ebx, dword ptr [esi + 01Ch]
mov dword ptr [esp + 040h], ecx
mov ecx, dword ptr [esi + 030h]
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [esi + 034h]
add esp, 018h
cmp edx, ecx
mov dword ptr [esp + 02Ch], eax
jae short loc_7ea3b8
sub ecx, edx
dec ecx
jmp short loc_7ea3bd
loc_7ea3b8:
mov ecx, dword ptr [esi + 02Ch]
sub ecx, edx
loc_7ea3bd:
test eax, eax
mov dword ptr [esp + 014h], ecx
je short loc_7ea3dc
xor ecx, ecx
cmp eax, 1
mov eax, dword ptr [esp + 010h]
setne cl
lea ecx, [ecx + ecx*1 + 7]
mov dword ptr [eax], ecx
db 0E9h,045h,0FFh,0FFh,0FFh ; jmp 0x7ea321
loc_7ea3dc:
mov eax, dword ptr [esp + 010h]
xor ecx, ecx
mov cl, byte ptr [eax + 010h]
mov dword ptr [eax], 1
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [eax + 014h]
mov dword ptr [eax + 8], ecx
loc_7ea3f4:
mov eax, dword ptr [eax + 0Ch]
cmp ebx, eax
mov dword ptr [esp + 018h], eax
jae short loc_7ea437
loc_7ea3ff:
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_7ea898
dec eax
mov ecx, ebx
mov dword ptr [esp + 028h], eax
xor eax, eax
mov al, byte ptr [ebp]
add ebx, 8
shl eax, cl
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 02Ch], 0
or ecx, eax
mov eax, dword ptr [esp + 018h]
inc ebp
cmp ebx, eax
mov dword ptr [esp + 024h], ecx
jb short loc_7ea3ff
loc_7ea437:
mov ecx, dword ptr [eax*4 + unk_8e21b8]
mov eax, dword ptr [esp + 024h]
and ecx, eax
mov eax, dword ptr [esp + 010h]
mov eax, dword ptr [eax + 8]
lea eax, [eax + ecx*8]
xor ecx, ecx
mov dword ptr [esp + 018h], eax
mov cl, byte ptr [eax + 1]
mov eax, dword ptr [esp + 024h]
shr eax, cl
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 024h], eax
mov eax, ecx
sub ebx, eax
mov eax, dword ptr [esp + 018h]
xor ecx, ecx
mov cl, byte ptr [eax]
test ecx, ecx
jne short loc_7ea48a
mov ecx, dword ptr [eax + 4]
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax + 8], ecx
mov dword ptr [eax], 6
db 0E9h,097h,0FEh,0FFh,0FFh ; jmp 0x7ea321
loc_7ea48a:
test cl, 010h
je short loc_7ea4ae
mov eax, dword ptr [esp + 010h]
and ecx, 0Fh
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 018h]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [eax], 2
mov dword ptr [eax + 4], ecx
db 0E9h,073h,0FEh,0FFh,0FFh ; jmp 0x7ea321
loc_7ea4ae:
test cl, 040h
jne short loc_7ea4d0
loc_7ea4b3:
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax + 0Ch], ecx
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [eax + 4]
lea ecx, [eax + ecx*8]
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax + 8], ecx
db 0E9h,051h,0FEh,0FFh,0FFh ; jmp 0x7ea321
loc_7ea4d0:
mov eax, dword ptr [esp + 010h]
test cl, 020h
je near ptr loc_7ea884
mov dword ptr [eax], 7
db 0E9h,039h,0FEh,0FFh,0FFh ; jmp 0x7ea321
loc_7ea4e8:
mov eax, dword ptr [eax + 8]
cmp ebx, eax
mov dword ptr [esp + 018h], eax
jae short loc_7ea52b
loc_7ea4f3:
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_7ea898
dec eax
mov ecx, ebx
mov dword ptr [esp + 028h], eax
xor eax, eax
mov al, byte ptr [ebp]
add ebx, 8
shl eax, cl
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 02Ch], 0
or ecx, eax
mov eax, dword ptr [esp + 018h]
inc ebp
cmp ebx, eax
mov dword ptr [esp + 024h], ecx
jb short loc_7ea4f3
loc_7ea52b:
mov ecx, dword ptr [eax*4 + unk_8e21b8]
mov eax, dword ptr [esp + 024h]
and ecx, eax
mov eax, dword ptr [esp + 010h]
add dword ptr [eax + 4], ecx
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 024h]
shr eax, cl
mov dword ptr [esp + 024h], eax
mov eax, ecx
sub ebx, eax
mov eax, dword ptr [esp + 010h]
xor ecx, ecx
mov cl, byte ptr [eax + 011h]
mov dword ptr [eax], 3
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [eax + 018h]
mov dword ptr [eax + 8], ecx
loc_7ea569:
mov eax, dword ptr [eax + 0Ch]
cmp ebx, eax
mov dword ptr [esp + 018h], eax
jae short loc_7ea5ac
loc_7ea574:
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_7ea898
dec eax
mov ecx, ebx
mov dword ptr [esp + 028h], eax
xor eax, eax
mov al, byte ptr [ebp]
add ebx, 8
shl eax, cl
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 02Ch], 0
or ecx, eax
mov eax, dword ptr [esp + 018h]
inc ebp
cmp ebx, eax
mov dword ptr [esp + 024h], ecx
jb short loc_7ea574
loc_7ea5ac:
mov ecx, dword ptr [eax*4 + unk_8e21b8]
mov eax, dword ptr [esp + 024h]
and ecx, eax
mov eax, dword ptr [esp + 010h]
mov eax, dword ptr [eax + 8]
lea eax, [eax + ecx*8]
xor ecx, ecx
mov dword ptr [esp + 018h], eax
mov cl, byte ptr [eax + 1]
mov eax, dword ptr [esp + 024h]
shr eax, cl
mov dword ptr [esp + 01Ch], ecx
sub ebx, ecx
xor ecx, ecx
mov dword ptr [esp + 024h], eax
mov eax, dword ptr [esp + 018h]
mov cl, byte ptr [eax]
test cl, 010h
je short loc_7ea608
mov eax, dword ptr [esp + 010h]
and ecx, 0Fh
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 018h]
mov ecx, dword ptr [ecx + 4]
mov dword ptr [eax], 4
mov dword ptr [eax + 0Ch], ecx
db 0E9h,019h,0FDh,0FFh,0FFh ; jmp 0x7ea321
loc_7ea608:
test cl, 040h
je near ptr loc_7ea4b3
mov eax, dword ptr [esp + 010h]
push -3
mov dword ptr [eax], 9
mov dword ptr [edi + 018h], offset aInvalidDistanc
jmp near ptr loc_7ea97f
loc_7ea629:
mov eax, dword ptr [eax + 8]
cmp ebx, eax
mov dword ptr [esp + 018h], eax
jae short loc_7ea66c
loc_7ea634:
mov eax, dword ptr [esp + 028h]
test eax, eax
je near ptr loc_7ea898
dec eax
mov ecx, ebx
mov dword ptr [esp + 028h], eax
xor eax, eax
mov al, byte ptr [ebp]
add ebx, 8
shl eax, cl
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esp + 02Ch], 0
or ecx, eax
mov eax, dword ptr [esp + 018h]
inc ebp
cmp ebx, eax
mov dword ptr [esp + 024h], ecx
jb short loc_7ea634
loc_7ea66c:
mov ecx, dword ptr [eax*4 + unk_8e21b8]
mov eax, dword ptr [esp + 024h]
and ecx, eax
mov eax, dword ptr [esp + 010h]
add dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 024h]
shr eax, cl
mov dword ptr [esp + 024h], eax
mov eax, ecx
sub ebx, eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], 5
loc_7ea69c:
mov eax, dword ptr [esi + 028h]
mov ecx, edx
sub ecx, eax
mov eax, dword ptr [esp + 010h]
mov eax, dword ptr [eax + 0Ch]
cmp ecx, eax
jae short loc_7ea6c5
mov eax, dword ptr [esi + 02Ch]
mov ecx, dword ptr [esi + 028h]
sub eax, ecx
mov ecx, dword ptr [esp + 010h]
sub eax, dword ptr [ecx + 0Ch]
add eax, edx
mov dword ptr [esp + 01Ch], eax
jmp short loc_7ea6cd
loc_7ea6c5:
mov ecx, edx
sub ecx, eax
mov dword ptr [esp + 01Ch], ecx
loc_7ea6cd:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je near ptr loc_7ea7be
loc_7ea6dc:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
jne near ptr loc_7ea77d
mov eax, dword ptr [esi + 02Ch]
cmp edx, eax
mov dword ptr [esp + 018h], eax
jne short loc_7ea716
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [esi + 028h]
cmp eax, ecx
je short loc_7ea716
mov edx, ecx
cmp edx, eax
jae short loc_7ea708
sub eax, edx
dec eax
jmp short loc_7ea70e
loc_7ea708:
mov eax, dword ptr [esp + 018h]
sub eax, edx
loc_7ea70e:
test eax, eax
mov dword ptr [esp + 014h], eax
jne short loc_7ea779
loc_7ea716:
mov dword ptr [esi + 034h], edx
mov edx, dword ptr [esp + 02Ch]
push edx
push edi
push esi
call near ptr sub_7eb120
mov edx, dword ptr [esi + 034h]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [esi + 030h]
add esp, 0Ch
cmp edx, eax
jae short loc_7ea73d
mov ecx, eax
sub ecx, edx
dec ecx
jmp short loc_7ea742
loc_7ea73d:
mov ecx, dword ptr [esi + 02Ch]
sub ecx, edx
loc_7ea742:
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esi + 02Ch]
cmp edx, ecx
mov dword ptr [esp + 018h], ecx
jne short loc_7ea76d
mov ecx, dword ptr [esi + 028h]
cmp eax, ecx
je short loc_7ea76d
mov edx, ecx
cmp edx, eax
jae short loc_7ea763
sub eax, edx
dec eax
jmp short loc_7ea769
loc_7ea763:
mov eax, dword ptr [esp + 018h]
sub eax, edx
loc_7ea769:
mov dword ptr [esp + 014h], eax
loc_7ea76d:
mov eax, dword ptr [esp + 014h]
test eax, eax
je near ptr loc_7ea8d3
loc_7ea779:
mov eax, dword ptr [esp + 010h]
loc_7ea77d:
mov ecx, dword ptr [esp + 01Ch]
inc edx
mov dword ptr [esp + 02Ch], 0
mov cl, byte ptr [ecx]
mov byte ptr [edx - 1], cl
mov ecx, dword ptr [esp + 01Ch]
inc ecx
mov dword ptr [esp + 01Ch], ecx
mov ecx, dword ptr [esp + 014h]
dec ecx
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esp + 01Ch]
cmp ecx, dword ptr [esi + 02Ch]
jne short loc_7ea7b1
mov ecx, dword ptr [esi + 028h]
mov dword ptr [esp + 01Ch], ecx
loc_7ea7b1:
mov ecx, dword ptr [eax + 4]
dec ecx
mov dword ptr [eax + 4], ecx
jne near ptr loc_7ea6dc
loc_7ea7be:
mov dword ptr [eax], 0
db 0E9h,058h,0FBh,0FFh,0FFh ; jmp 0x7ea321
loc_7ea7c9:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
jne near ptr loc_7ea866
mov eax, dword ptr [esi + 02Ch]
cmp edx, eax
mov dword ptr [esp + 018h], eax
jne short loc_7ea803
mov eax, dword ptr [esi + 030h]
mov ecx, dword ptr [esi + 028h]
cmp eax, ecx
je short loc_7ea803
mov edx, ecx
cmp edx, eax
jae short loc_7ea7f5
sub eax, edx
dec eax
jmp short loc_7ea7fb
loc_7ea7f5:
mov eax, dword ptr [esp + 018h]
sub eax, edx
loc_7ea7fb:
test eax, eax
mov dword ptr [esp + 014h], eax
jne short loc_7ea862
loc_7ea803:
mov dword ptr [esi + 034h], edx
mov edx, dword ptr [esp + 02Ch]
push edx
push edi
push esi
call near ptr sub_7eb120
mov edx, dword ptr [esi + 034h]
mov dword ptr [esp + 038h], eax
mov eax, dword ptr [esi + 030h]
add esp, 0Ch
cmp edx, eax
jae short loc_7ea82a
mov ecx, eax
sub ecx, edx
dec ecx
jmp short loc_7ea82f
loc_7ea82a:
mov ecx, dword ptr [esi + 02Ch]
sub ecx, edx
loc_7ea82f:
mov dword ptr [esp + 014h], ecx
mov ecx, dword ptr [esi + 02Ch]
cmp edx, ecx
mov dword ptr [esp + 018h], ecx
jne short loc_7ea85a
mov ecx, dword ptr [esi + 028h]
cmp eax, ecx
je short loc_7ea85a
mov edx, ecx
cmp edx, eax
jae short loc_7ea850
sub eax, edx
dec eax
jmp short loc_7ea856
loc_7ea850:
mov eax, dword ptr [esp + 018h]
sub eax, edx
loc_7ea856:
mov dword ptr [esp + 014h], eax
loc_7ea85a:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_7ea8d3
loc_7ea862:
mov eax, dword ptr [esp + 010h]
loc_7ea866:
mov cl, byte ptr [eax + 8]
mov dword ptr [esp + 02Ch], 0
mov byte ptr [edx], cl
mov ecx, dword ptr [esp + 014h]
inc edx
dec ecx
mov dword ptr [eax], 0
db 0E9h,099h,0FAh,0FFh,0FFh ; jmp 0x7ea31d
loc_7ea884:
mov dword ptr [eax], 9
mov dword ptr [edi + 018h], offset aInvalidLiteral
push -3
jmp near ptr loc_7ea97f
loc_7ea898:
mov eax, dword ptr [esp + 024h]
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 020h], eax
mov ebx, dword ptr [edi]
mov eax, dword ptr [edi + 8]
mov ecx, ebp
sub ecx, ebx
mov dword ptr [edi + 4], 0
add eax, ecx
mov dword ptr [edi], ebp
mov dword ptr [edi + 8], eax
mov dword ptr [esi + 034h], edx
mov edx, dword ptr [esp + 02Ch]
push edx
push edi
push esi
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
loc_7ea8d3:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 01Ch], ebx
mov ebx, dword ptr [edi]
mov eax, ebp
mov dword ptr [edi + 4], ecx
mov ecx, dword ptr [edi + 8]
sub eax, ebx
add ecx, eax
mov dword ptr [edi + 8], ecx
mov ecx, dword ptr [esp + 02Ch]
push ecx
jmp near ptr loc_7ea99e
loc_7ea8fc:
cmp ebx, 7
jbe short loc_7ea90e
mov ecx, dword ptr [esp + 028h]
sub ebx, 8
inc ecx
dec ebp
mov dword ptr [esp + 028h], ecx
loc_7ea90e:
mov dword ptr [esi + 034h], edx
mov edx, dword ptr [esp + 02Ch]
push edx
push edi
push esi
call near ptr sub_7eb120
mov edx, dword ptr [esi + 034h]
mov ecx, dword ptr [esi + 030h]
add esp, 0Ch
cmp ecx, edx
je short loc_7ea94c
mov ecx, dword ptr [esp + 024h]
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 020h], ecx
mov ecx, dword ptr [esp + 028h]
mov ebx, dword ptr [edi]
mov dword ptr [edi + 4], ecx
mov ecx, ebp
push eax
sub ecx, ebx
mov ebx, dword ptr [edi + 8]
add ebx, ecx
mov dword ptr [edi + 8], ebx
jmp short loc_7ea99e
loc_7ea94c:
mov eax, dword ptr [esp + 010h]
mov dword ptr [eax], 8
loc_7ea956:
push 1
jmp short loc_7ea97f
loc_7ea95a:
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 020h], eax
mov dword ptr [esi + 01Ch], ebx
mov ebx, dword ptr [edi]
mov eax, ebp
mov dword ptr [edi + 4], ecx
mov ecx, dword ptr [edi + 8]
sub eax, ebx
push -3
add ecx, eax
mov dword ptr [edi + 8], ecx
jmp short loc_7ea99e
loc_7ea97d:
push -2
loc_7ea97f:
mov ecx, dword ptr [esp + 028h]
mov eax, dword ptr [esp + 02Ch]
mov dword ptr [esi + 01Ch], ebx
mov dword ptr [esi + 020h], ecx
mov ebx, dword ptr [edi]
mov ecx, ebp
mov dword ptr [edi + 4], eax
mov eax, dword ptr [edi + 8]
sub ecx, ebx
add eax, ecx
mov dword ptr [edi + 8], eax
loc_7ea99e:
push edi
mov dword ptr [edi], ebp
push esi
mov dword ptr [esi + 034h], edx
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_7ea9b8:
dd offset loc_7ea333
dd offset loc_7ea3f4
dd offset loc_7ea4e8
dd offset loc_7ea569
dd offset loc_7ea629
dd offset loc_7ea69c
dd offset loc_7ea7c9
dd offset loc_7ea8fc
dd offset loc_7ea956
dd offset loc_7ea95a
.text ends
end
