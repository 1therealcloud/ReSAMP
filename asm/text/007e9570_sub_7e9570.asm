.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInvalidBitLeng:byte
extern aInvalidBlockTy:byte
extern aInvalidStoredB:byte
extern aTooManyLengthO:byte
extern sub_7ea2a0:near
extern sub_7ea2e0:near
extern sub_7ea9e0:near
extern sub_7eaa00:near
extern sub_7eaf60:near
extern sub_7eb0f0:near
extern sub_7eb120:near
extern unk_884160:byte
extern unk_8e21b8:byte
public sub_7e9570
public loc_7e95a9
public loc_7e95ae
public loc_7e95b2
public loc_7e95c4
public loc_7e95d5
public loc_7e9607
public loc_7e9622
public loc_7e9640
public loc_7e969f
public loc_7e96b4
public loc_7e96c5
public loc_7e96f1
public loc_7e9727
public loc_7e9765
public loc_7e9767
public loc_7e976f
public loc_7e979e
public loc_7e97a3
public loc_7e97ca
public loc_7e97d0
public loc_7e97d4
public loc_7e97e0
public loc_7e97f1
public loc_7e97f7
public loc_7e9845
public loc_7e9856
public loc_7e9867
public loc_7e9895
public loc_7e98f4
public loc_7e98fc
public loc_7e990c
public loc_7e9915
public loc_7e9949
public loc_7e997a
public loc_7e9986
public loc_7e99a7
public loc_7e99dd
public loc_7e99e5
public loc_7e9a0b
public loc_7e9a0f
public loc_7e9a16
public loc_7e9a4a
public loc_7e9a87
public loc_7e9a96
public loc_7e9a9d
public loc_7e9ac2
public loc_7e9af7
public loc_7e9b5d
public loc_7e9b5f
public loc_7e9b75
public loc_7e9b95
public loc_7e9c32
public loc_7e9c3a
public loc_7e9cb9
public loc_7e9cbe
public loc_7e9cd8
public loc_7e9d17
public loc_7e9d53
public loc_7e9d86
public loc_7e9dc1
public loc_7e9e06
public loc_7e9e36
public loc_7e9e75
public loc_7e9ea1
public loc_7e9edd
public loc_7e9ef8
public loc_7e9f37
public loc_7e9f51
public loc_7e9f90
public loc_7e9fe4
public loc_7e9fe9
public loc_7e9ff1
public loc_7ea030
public loc_7ea06c
public loc_7ea074
public loc_7ea080
public loc_7ea0c0
public loc_7ea0d3
public loc_7ea0db
public loc_7ea0e7
public loc_7ea11f
public loc_7ea138
public loc_7ea145
public loc_7ea14f
public loc_7ea15b
public loc_7ea160
public loc_7ea17c
public loc_7ea1a4
.text segment byte public use32 'CODE'
sub_7e9570:
sub esp, 034h
mov eax, dword ptr [esp + 03Ch]
push ebx
mov ebx, dword ptr [esp + 03Ch]
push ebp
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [ebx + 020h]
mov ebp, dword ptr [ebx + 01Ch]
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [ebx + 034h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [ebx + 030h]
push esi
cmp ecx, eax
push edi
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 048h], ecx
jae short loc_7e95a9
sub eax, ecx
dec eax
jmp short loc_7e95ae
loc_7e95a9:
mov eax, dword ptr [ebx + 02Ch]
sub eax, ecx
loc_7e95ae:
mov dword ptr [esp + 01Ch], eax
loc_7e95b2:
mov eax, dword ptr [ebx]
cmp eax, 9
db 0Fh,087h,07Bh,0Bh,00h,00h ; ja 0x7ea138
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7ea17c]
dd offset loc_7ea17c
loc_7e95c4:
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 018h]
cmp ebp, 3
jae short loc_7e9607
mov eax, dword ptr [esp + 014h]
loc_7e95d5:
test eax, eax
db 0Fh,084h,0FBh,06h,00h,00h ; je 0x7e9cd8
xor ecx, ecx
dec eax
mov cl, byte ptr [edi]
mov dword ptr [esp + 050h], 0
mov edx, ecx
mov ecx, ebp
shl edx, cl
add ebp, 8
mov dword ptr [esp + 014h], eax
or esi, edx
inc edi
cmp ebp, 3
mov dword ptr [esp + 018h], esi
mov dword ptr [esp + 010h], edi
jb short loc_7e95d5
loc_7e9607:
mov eax, esi
and eax, 7
mov ecx, eax
shr eax, 1
and ecx, 1
cmp eax, 3
mov dword ptr [ebx + 018h], ecx
db 077h,097h ; ja 0x7e95b2
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x7ea1a4]
dd offset loc_7ea1a4
loc_7e9622:
sub ebp, 3
mov dword ptr [ebx], 1
mov ecx, ebp
and ecx, 7
shr esi, 3
shr esi, cl
sub ebp, ecx
mov dword ptr [esp + 018h], esi
db 0E9h,072h,0FFh,0FFh,0FFh ; jmp 0x7e95b2
loc_7e9640:
mov edx, dword ptr [esp + 04Ch]
lea eax, [esp + 024h]
push edx
lea ecx, [esp + 02Ch]
push eax
lea edx, [esp + 034h]
push ecx
lea eax, [esp + 03Ch]
push edx
push eax
call near ptr sub_7eb0f0
mov ecx, dword ptr [esp + 060h]
mov edx, dword ptr [esp + 038h]
mov eax, dword ptr [esp + 03Ch]
push ecx
mov ecx, dword ptr [esp + 044h]
push edx
mov edx, dword ptr [esp + 04Ch]
push eax
push ecx
push edx
call near ptr sub_7ea2a0
add esp, 028h
mov dword ptr [ebx + 4], eax
test eax, eax
je near ptr loc_7e9d17
shr esi, 3
mov dword ptr [esp + 018h], esi
sub ebp, 3
mov dword ptr [ebx], 6
db 0E9h,013h,0FFh,0FFh,0FFh ; jmp 0x7e95b2
loc_7e969f:
shr esi, 3
mov dword ptr [esp + 018h], esi
sub ebp, 3
mov dword ptr [ebx], 3
db 0E9h,0FEh,0FEh,0FFh,0FFh ; jmp 0x7e95b2
loc_7e96b4:
mov eax, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 018h]
cmp ebp, 020h
jae short loc_7e96f1
loc_7e96c5:
xor edx, edx
cmp edi, edx
je near ptr loc_7e9d86
xor ecx, ecx
mov dword ptr [esp + 050h], edx
mov cl, byte ptr [eax]
dec edi
mov edx, ecx
mov ecx, ebp
shl edx, cl
add ebp, 8
mov dword ptr [esp + 014h], edi
or esi, edx
inc eax
cmp ebp, 020h
mov dword ptr [esp + 010h], eax
jb short loc_7e96c5
loc_7e96f1:
mov edx, esi
mov ecx, esi
not edx
and ecx, 0FFFFh
shr edx, 010h
cmp edx, ecx
jne near ptr loc_7e9dc1
xor ebp, ebp
mov eax, ecx
cmp eax, ebp
mov dword ptr [ebx + 4], ecx
mov dword ptr [esp + 018h], ebp
je near ptr loc_7e9845
mov eax, 2
mov dword ptr [ebx], eax
db 0E9h,08Bh,0FEh,0FFh,0FFh ; jmp 0x7e95b2
loc_7e9727:
mov edi, dword ptr [esp + 014h]
test edi, edi
je near ptr loc_7e9e06
mov ecx, dword ptr [esp + 01Ch]
test ecx, ecx
jne near ptr loc_7e97e0
mov ecx, dword ptr [ebx + 02Ch]
mov edx, dword ptr [esp + 048h]
cmp edx, ecx
jne short loc_7e976f
mov eax, dword ptr [ebx + 030h]
mov esi, dword ptr [ebx + 028h]
cmp eax, esi
je short loc_7e976f
mov edx, esi
cmp edx, eax
mov dword ptr [esp + 048h], edx
jae short loc_7e9765
sub eax, edx
dec eax
mov ecx, eax
jmp short loc_7e9767
loc_7e9765:
sub ecx, edx
loc_7e9767:
test ecx, ecx
mov dword ptr [esp + 01Ch], ecx
jne short loc_7e97e0
loc_7e976f:
mov eax, dword ptr [esp + 050h]
mov edi, dword ptr [esp + 04Ch]
push eax
push edi
push ebx
mov dword ptr [ebx + 034h], edx
call near ptr sub_7eb120
mov edx, dword ptr [ebx + 034h]
mov esi, dword ptr [ebx + 030h]
add esp, 0Ch
cmp edx, esi
mov dword ptr [esp + 050h], eax
mov dword ptr [esp + 048h], edx
jae short loc_7e979e
mov ecx, esi
sub ecx, edx
dec ecx
jmp short loc_7e97a3
loc_7e979e:
mov ecx, dword ptr [ebx + 02Ch]
sub ecx, edx
loc_7e97a3:
mov eax, dword ptr [ebx + 02Ch]
mov dword ptr [esp + 01Ch], ecx
cmp edx, eax
mov dword ptr [esp + 020h], eax
jne short loc_7e97d4
mov eax, dword ptr [ebx + 028h]
cmp esi, eax
je short loc_7e97d4
mov edx, eax
cmp edx, esi
mov dword ptr [esp + 048h], edx
jae short loc_7e97ca
sub esi, edx
dec esi
mov ecx, esi
jmp short loc_7e97d0
loc_7e97ca:
mov ecx, dword ptr [esp + 020h]
sub ecx, edx
loc_7e97d0:
mov dword ptr [esp + 01Ch], ecx
loc_7e97d4:
test ecx, ecx
je near ptr loc_7e9e36
mov edi, dword ptr [esp + 014h]
loc_7e97e0:
mov eax, dword ptr [ebx + 4]
mov dword ptr [esp + 050h], 0
cmp eax, edi
jbe short loc_7e97f1
mov eax, edi
loc_7e97f1:
cmp eax, ecx
jbe short loc_7e97f7
mov eax, ecx
loc_7e97f7:
mov esi, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 048h]
mov ecx, eax
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [esp + 01Ch]
and ecx, 3
sub edx, eax
rep movsb
mov ecx, dword ptr [esp + 010h]
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [esp + 048h]
add ecx, eax
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [ebx + 4]
sub edi, eax
add esi, eax
sub ecx, eax
mov dword ptr [esp + 014h], edi
mov dword ptr [esp + 048h], esi
mov dword ptr [esp + 01Ch], edx
mov dword ptr [ebx + 4], ecx
db 0Fh,085h,06Dh,0FDh,0FFh,0FFh ; jne 0x7e95b2
loc_7e9845:
mov eax, dword ptr [ebx + 018h]
neg eax
sbb eax, eax
and eax, 7
mov dword ptr [ebx], eax
db 0E9h,05Ch,0FDh,0FFh,0FFh ; jmp 0x7e95b2
loc_7e9856:
mov edi, dword ptr [esp + 018h]
cmp ebp, 0Eh
jae short loc_7e9895
mov esi, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
loc_7e9867:
test esi, esi
je near ptr loc_7e9e75
xor ecx, ecx
dec esi
mov cl, byte ptr [eax]
mov dword ptr [esp + 050h], 0
mov edx, ecx
mov ecx, ebp
shl edx, cl
add ebp, 8
mov dword ptr [esp + 014h], esi
or edi, edx
inc eax
cmp ebp, 0Eh
mov dword ptr [esp + 010h], eax
jb short loc_7e9867
loc_7e9895:
mov eax, edi
and eax, 03FFFh
mov ecx, eax
mov dword ptr [ebx + 4], eax
and ecx, 01Fh
cmp ecx, 01Dh
ja near ptr loc_7e9edd
shr eax, 5
and eax, 01Fh
cmp eax, 01Dh
ja near ptr loc_7e9edd
mov esi, dword ptr [esp + 04Ch]
lea eax, [eax + ecx*1 + 0102h]
push 4
push eax
mov ecx, dword ptr [esi + 028h]
push ecx
call dword ptr [esi + 020h]
add esp, 0Ch
mov dword ptr [ebx + 0Ch], eax
test eax, eax
je near ptr loc_7e9ea1
shr edi, 0Eh
sub ebp, 0Eh
mov dword ptr [ebx + 8], 0
mov dword ptr [ebx], 4
jmp short loc_7e98fc
loc_7e98f4:
mov edi, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 04Ch]
loc_7e98fc:
mov edx, dword ptr [ebx + 4]
mov eax, dword ptr [ebx + 8]
shr edx, 0Ah
add edx, 4
cmp eax, edx
jae short loc_7e997a
loc_7e990c:
cmp ebp, 3
jae short loc_7e9949
mov eax, dword ptr [esp + 010h]
loc_7e9915:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
je near ptr loc_7e9ef8
mov edx, ecx
xor ecx, ecx
mov cl, byte ptr [eax]
dec edx
mov dword ptr [esp + 014h], edx
mov edx, ecx
mov ecx, ebp
add ebp, 8
shl edx, cl
mov dword ptr [esp + 050h], 0
or edi, edx
inc eax
cmp ebp, 3
mov dword ptr [esp + 010h], eax
jb short loc_7e9915
loc_7e9949:
mov ecx, dword ptr [ebx + 8]
mov eax, edi
and eax, 7
sub ebp, 3
mov edx, dword ptr [ecx*4 + unk_884160]
mov ecx, dword ptr [ebx + 0Ch]
shr edi, 3
mov dword ptr [ecx + edx*4], eax
mov edx, dword ptr [ebx + 8]
inc edx
mov dword ptr [ebx + 8], edx
mov eax, edx
mov edx, dword ptr [ebx + 4]
shr edx, 0Ah
add edx, 4
cmp eax, edx
jb short loc_7e990c
loc_7e997a:
mov ecx, dword ptr [ebx + 8]
mov eax, 013h
cmp ecx, eax
jae short loc_7e99a7
loc_7e9986:
mov ecx, dword ptr [ebx + 8]
mov edx, dword ptr [ecx*4 + unk_884160]
mov ecx, dword ptr [ebx + 0Ch]
mov dword ptr [ecx + edx*4], 0
mov edx, dword ptr [ebx + 8]
inc edx
mov ecx, edx
mov dword ptr [ebx + 8], edx
cmp ecx, eax
jb short loc_7e9986
loc_7e99a7:
mov edx, dword ptr [ebx + 024h]
push esi
lea ecx, [ebx + 014h]
lea eax, [ebx + 010h]
push edx
mov edx, dword ptr [ebx + 0Ch]
push ecx
push eax
push edx
mov dword ptr [eax], 7
call near ptr sub_7eaa00
add esp, 014h
mov dword ptr [esp + 01Ch], eax
test eax, eax
jne near ptr loc_7e9f37
mov dword ptr [ebx + 8], eax
mov dword ptr [ebx], 5
jmp short loc_7e99e5
loc_7e99dd:
mov edi, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 04Ch]
loc_7e99e5:
mov ecx, dword ptr [ebx + 4]
mov eax, dword ptr [esp + 010h]
mov edx, ecx
and ecx, 01Fh
shr edx, 5
and edx, 01Fh
lea ecx, [edx + ecx*1 + 0102h]
mov edx, dword ptr [ebx + 8]
cmp edx, ecx
jae near ptr loc_7e9b95
jmp short loc_7e9a0f
loc_7e9a0b:
mov eax, dword ptr [esp + 010h]
loc_7e9a0f:
mov ecx, dword ptr [ebx + 010h]
cmp ebp, ecx
jae short loc_7e9a4a
loc_7e9a16:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
je near ptr loc_7e9f51
mov edx, ecx
mov ecx, ebp
dec edx
add ebp, 8
mov dword ptr [esp + 014h], edx
xor edx, edx
mov dl, byte ptr [eax]
mov dword ptr [esp + 050h], 0
shl edx, cl
mov ecx, dword ptr [ebx + 010h]
or edi, edx
inc eax
cmp ebp, ecx
mov dword ptr [esp + 010h], eax
jb short loc_7e9a16
loc_7e9a4a:
mov ecx, dword ptr [ecx*4 + unk_8e21b8]
mov edx, dword ptr [ebx + 014h]
and ecx, edi
lea edx, [edx + ecx*8]
xor ecx, ecx
mov cl, byte ptr [edx + 1]
mov edx, dword ptr [edx + 4]
cmp edx, 010h
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 038h], edx
jae short loc_7e9a87
mov eax, dword ptr [ebx + 8]
sub ebp, ecx
shr edi, cl
mov ecx, dword ptr [ebx + 0Ch]
mov dword ptr [ecx + eax*4], edx
mov eax, dword ptr [ebx + 8]
inc eax
mov dword ptr [ebx + 8], eax
jmp near ptr loc_7e9b75
loc_7e9a87:
cmp edx, 012h
jne short loc_7e9a96
mov dword ptr [esp + 020h], 7
jmp short loc_7e9a9d
loc_7e9a96:
lea ecx, [edx - 0Eh]
mov dword ptr [esp + 020h], ecx
loc_7e9a9d:
xor ecx, ecx
cmp edx, 012h
mov edx, dword ptr [esp + 020h]
sete cl
lea ecx, [ecx*8 + 3]
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [esp + 01Ch]
add ecx, edx
cmp ebp, ecx
mov dword ptr [esp + 034h], ecx
jae short loc_7e9af7
loc_7e9ac2:
mov ecx, dword ptr [esp + 014h]
test ecx, ecx
je near ptr loc_7e9f51
mov edx, ecx
mov ecx, ebp
dec edx
add ebp, 8
mov dword ptr [esp + 014h], edx
xor edx, edx
mov dl, byte ptr [eax]
mov dword ptr [esp + 050h], 0
shl edx, cl
mov ecx, dword ptr [esp + 034h]
or edi, edx
inc eax
cmp ebp, ecx
mov dword ptr [esp + 010h], eax
jb short loc_7e9ac2
loc_7e9af7:
mov ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esp + 018h]
shr edi, cl
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [ecx*4 + unk_8e21b8]
and eax, edi
add edx, eax
mov eax, dword ptr [ebx + 4]
mov dword ptr [esp + 018h], edx
mov edx, dword ptr [esp + 01Ch]
shr edi, cl
add ecx, edx
mov edx, eax
shr edx, 5
and edx, 01Fh
and eax, 01Fh
sub ebp, ecx
mov ecx, dword ptr [ebx + 8]
lea eax, [edx + eax*1 + 0102h]
mov edx, dword ptr [esp + 018h]
add edx, ecx
cmp edx, eax
ja near ptr loc_7e9f90
cmp dword ptr [esp + 038h], 010h
jne short loc_7e9b5d
cmp ecx, 1
jb near ptr loc_7e9f90
mov eax, dword ptr [ebx + 0Ch]
mov eax, dword ptr [eax + ecx*4 - 4]
jmp short loc_7e9b5f
loc_7e9b5d:
xor eax, eax
loc_7e9b5f:
mov edx, dword ptr [ebx + 0Ch]
inc ecx
mov dword ptr [edx + ecx*4 - 4], eax
mov edx, dword ptr [esp + 018h]
dec edx
mov dword ptr [esp + 018h], edx
jne short loc_7e9b5f
mov dword ptr [ebx + 8], ecx
loc_7e9b75:
mov eax, dword ptr [ebx + 4]
mov ecx, dword ptr [ebx + 8]
mov edx, eax
and eax, 01Fh
shr edx, 5
and edx, 01Fh
lea eax, [edx + eax*1 + 0102h]
cmp ecx, eax
jb near ptr loc_7e9a0b
loc_7e9b95:
mov ecx, dword ptr [ebx + 024h]
mov eax, dword ptr [ebx + 4]
push esi
push ecx
lea edx, [esp + 044h]
lea ecx, [esp + 048h]
push edx
push ecx
lea edx, [esp + 030h]
lea ecx, [esp + 028h]
push edx
mov edx, dword ptr [ebx + 0Ch]
push ecx
mov ecx, eax
shr ecx, 5
and ecx, 01Fh
and eax, 01Fh
inc ecx
push edx
add eax, 0101h
push ecx
push eax
mov dword ptr [ebx + 014h], 0
mov dword ptr [esp + 03Ch], 9
mov dword ptr [esp + 044h], 6
call near ptr sub_7eaf60
mov edx, dword ptr [ebx + 0Ch]
mov dword ptr [esp + 040h], eax
mov eax, dword ptr [esi + 028h]
push edx
push eax
call dword ptr [esi + 024h]
mov eax, dword ptr [esp + 048h]
add esp, 02Ch
test eax, eax
jne near ptr loc_7e9fe4
mov ecx, dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 020h]
push esi
push ecx
mov ecx, dword ptr [esp + 020h]
push edx
push eax
push ecx
call near ptr sub_7ea2a0
add esp, 014h
test eax, eax
je near ptr loc_7ea030
mov dword ptr [ebx + 4], eax
mov dword ptr [ebx], 6
jmp short loc_7e9c3a
loc_7e9c32:
mov edi, dword ptr [esp + 018h]
mov esi, dword ptr [esp + 04Ch]
loc_7e9c3a:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ebx + 020h], edi
mov dword ptr [ebx + 01Ch], ebp
mov edi, dword ptr [esi]
mov ecx, eax
mov dword ptr [esi + 4], edx
mov edx, dword ptr [esi + 8]
sub ecx, edi
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 050h]
add edx, ecx
mov dword ptr [esi + 8], edx
mov edx, dword ptr [esp + 048h]
push eax
push esi
push ebx
mov dword ptr [ebx + 034h], edx
call near ptr sub_7ea2e0
add esp, 0Ch
cmp eax, 1
jne near ptr loc_7ea0c0
mov ecx, dword ptr [ebx + 4]
push esi
push ecx
mov dword ptr [esp + 058h], 0
call near ptr sub_7ea9e0
mov eax, dword ptr [ebx + 020h]
mov ecx, dword ptr [ebx + 034h]
mov edi, dword ptr [esi]
mov edx, dword ptr [esi + 4]
mov ebp, dword ptr [ebx + 01Ch]
mov dword ptr [esp + 020h], eax
mov eax, dword ptr [ebx + 030h]
add esp, 8
cmp ecx, eax
mov dword ptr [esp + 010h], edi
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 048h], ecx
jae short loc_7e9cb9
sub eax, ecx
dec eax
jmp short loc_7e9cbe
loc_7e9cb9:
mov eax, dword ptr [ebx + 02Ch]
sub eax, ecx
loc_7e9cbe:
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [ebx + 018h]
test eax, eax
jne near ptr loc_7ea06c
mov dword ptr [ebx], 0
db 0E9h,0DAh,0F8h,0FFh,0FFh ; jmp 0x7e95b2
loc_7e9cd8:
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [ebx + 020h], esi
mov dword ptr [ebx + 01Ch], ebp
mov ecx, edi
mov edx, dword ptr [eax]
mov ebp, dword ptr [eax + 8]
sub ecx, edx
mov edx, dword ptr [esp + 048h]
add ebp, ecx
mov ecx, dword ptr [esp + 050h]
push ecx
push eax
mov dword ptr [eax + 4], 0
mov dword ptr [eax + 8], ebp
mov dword ptr [eax], edi
push ebx
mov dword ptr [ebx + 034h], edx
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7e9d17:
mov eax, dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ebx + 020h], esi
mov dword ptr [ebx + 01Ch], ebp
mov ebp, dword ptr [eax + 8]
mov dword ptr [eax + 4], edx
mov edx, dword ptr [eax]
mov ecx, edi
sub ecx, edx
mov edx, dword ptr [esp + 048h]
add ebp, ecx
push -4
push eax
mov dword ptr [eax + 8], ebp
mov dword ptr [eax], edi
push ebx
mov dword ptr [ebx + 034h], edx
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7e9d53:
mov eax, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [ebx], 9
add ebp, -3
shr esi, 3
mov dword ptr [eax + 018h], offset aInvalidBlockTy
mov dword ptr [ebx + 020h], esi
mov dword ptr [ebx + 01Ch], ebp
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [eax]
mov edx, edi
sub edx, ecx
mov dword ptr [eax], edi
push -3
jmp near ptr loc_7ea15b
loc_7e9d86:
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [ebx + 020h], esi
mov dword ptr [ebx + 01Ch], ebp
mov esi, dword ptr [ecx]
mov ebp, dword ptr [ecx + 8]
mov dword ptr [ecx + 4], edx
mov edx, eax
sub edx, esi
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 048h]
add ebp, edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [ecx + 8], ebp
push edx
push ecx
push ebx
mov dword ptr [ebx + 034h], eax
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7e9dc1:
mov ecx, dword ptr [esp + 04Ch]
mov dword ptr [ebx], 9
mov edx, eax
push -3
mov dword ptr [ecx + 018h], offset aInvalidStoredB
mov dword ptr [ebx + 020h], esi
mov dword ptr [ebx + 01Ch], ebp
mov esi, dword ptr [ecx]
mov ebp, dword ptr [ecx + 8]
sub edx, esi
add ebp, edx
mov dword ptr [ecx], eax
mov eax, dword ptr [esp + 04Ch]
push ecx
mov dword ptr [ecx + 4], edi
mov dword ptr [ecx + 8], ebp
push ebx
mov dword ptr [ebx + 034h], eax
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7e9e06:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [ebx + 020h], ecx
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ebx + 01Ch], ebp
mov esi, dword ptr [eax]
mov ebp, dword ptr [eax + 8]
mov edx, ecx
sub edx, esi
mov dword ptr [eax + 4], 0
add ebp, edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [eax], ecx
push edx
jmp near ptr loc_7ea160
loc_7e9e36:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [ebx + 020h], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebx + 01Ch], ebp
mov ebp, dword ptr [edi]
mov esi, dword ptr [edi + 8]
mov dword ptr [edi + 4], ecx
mov ecx, eax
mov dword ptr [edi], eax
sub ecx, ebp
add esi, ecx
mov dword ptr [edi + 8], esi
mov dword ptr [ebx + 034h], edx
mov edx, dword ptr [esp + 050h]
push edx
push edi
push ebx
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7e9e75:
mov eax, dword ptr [esp + 04Ch]
mov ecx, dword ptr [esp + 010h]
mov dword ptr [ebx + 020h], edi
mov dword ptr [ebx + 01Ch], ebp
mov esi, dword ptr [eax]
mov ebp, dword ptr [eax + 8]
mov edx, ecx
mov dword ptr [eax + 4], 0
sub edx, esi
mov dword ptr [eax], ecx
add ebp, edx
mov edx, dword ptr [esp + 050h]
push edx
jmp near ptr loc_7ea160
loc_7e9ea1:
mov eax, dword ptr [esp + 014h]
mov dword ptr [ebx + 020h], edi
mov dword ptr [ebx + 01Ch], ebp
mov edi, dword ptr [esi]
mov edx, dword ptr [esi + 8]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esp + 010h]
push -4
mov ecx, eax
push esi
sub ecx, edi
mov dword ptr [esi], eax
add edx, ecx
push ebx
mov dword ptr [esi + 8], edx
mov edx, dword ptr [esp + 054h]
mov dword ptr [ebx + 034h], edx
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7e9edd:
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [ebx], 9
push -3
mov dword ptr [eax + 018h], offset aTooManyLengthO
mov dword ptr [ebx + 020h], edi
jmp near ptr loc_7ea145
loc_7e9ef8:
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebx + 020h], edi
mov dword ptr [ebx + 01Ch], ebp
mov edi, dword ptr [esi]
mov ecx, dword ptr [esi + 8]
mov edx, eax
sub edx, edi
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 048h]
add ecx, edx
mov dword ptr [esi + 8], ecx
mov ecx, dword ptr [esp + 050h]
push ecx
push esi
mov dword ptr [esi + 4], 0
push ebx
mov dword ptr [ebx + 034h], eax
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7e9f37:
mov edx, dword ptr [ebx + 0Ch]
mov eax, dword ptr [esi + 028h]
push edx
push eax
call dword ptr [esi + 024h]
mov eax, dword ptr [esp + 024h]
add esp, 8
cmp eax, -3
jmp near ptr loc_7e9fe9
loc_7e9f51:
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebx + 020h], edi
mov dword ptr [ebx + 01Ch], ebp
mov edi, dword ptr [esi]
mov ecx, dword ptr [esi + 8]
mov edx, eax
sub edx, edi
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 048h]
add ecx, edx
mov dword ptr [esi + 8], ecx
mov ecx, dword ptr [esp + 050h]
push ecx
push esi
mov dword ptr [esi + 4], 0
push ebx
mov dword ptr [ebx + 034h], eax
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7e9f90:
mov edx, dword ptr [ebx + 0Ch]
mov eax, dword ptr [esi + 028h]
push edx
push eax
call dword ptr [esi + 024h]
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [ebx], 9
mov dword ptr [esi + 018h], offset aInvalidBitLeng
mov dword ptr [ebx + 020h], edi
mov dword ptr [ebx + 01Ch], ebp
mov edi, dword ptr [esi]
mov edx, eax
mov dword ptr [esi + 4], ecx
mov ecx, dword ptr [esi + 8]
sub edx, edi
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 050h]
add ecx, edx
push -3
push esi
mov dword ptr [esi + 8], ecx
push ebx
mov dword ptr [ebx + 034h], eax
call near ptr sub_7eb120
add esp, 014h
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7e9fe4:
cmp dword ptr [esp + 01Ch], -3
loc_7e9fe9:
jne short loc_7e9ff1
mov dword ptr [ebx], 9
loc_7e9ff1:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [ebx + 020h], edi
mov dword ptr [ebx + 01Ch], ebp
mov edi, dword ptr [esi]
mov edx, eax
mov dword ptr [esi + 4], ecx
mov ecx, dword ptr [esi + 8]
sub edx, edi
mov dword ptr [esi], eax
mov eax, dword ptr [esp + 048h]
add ecx, edx
mov dword ptr [esi + 8], ecx
mov ecx, dword ptr [esp + 01Ch]
push ecx
push esi
push ebx
mov dword ptr [ebx + 034h], eax
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7ea030:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ebx + 020h], edi
mov dword ptr [ebx + 01Ch], ebp
mov edi, dword ptr [esi]
mov ecx, eax
mov dword ptr [esi + 4], edx
mov edx, dword ptr [esi + 8]
sub ecx, edi
push -4
add edx, ecx
push esi
mov dword ptr [esi + 8], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [esi], eax
push ebx
mov dword ptr [ebx + 034h], edx
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7ea06c:
mov dword ptr [ebx], 7
jmp short loc_7ea080
loc_7ea074:
mov ecx, dword ptr [esp + 048h]
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 04Ch]
loc_7ea080:
mov eax, dword ptr [esp + 050h]
mov dword ptr [ebx + 034h], ecx
push eax
push esi
push ebx
call near ptr sub_7eb120
mov ecx, dword ptr [ebx + 034h]
mov edx, dword ptr [ebx + 030h]
add esp, 0Ch
cmp edx, ecx
je short loc_7ea0d3
mov edx, dword ptr [esp + 018h]
mov dword ptr [ebx + 01Ch], ebp
mov dword ptr [ebx + 020h], edx
mov edx, dword ptr [esp + 014h]
mov ebp, dword ptr [esi]
mov dword ptr [esi + 4], edx
mov edx, edi
mov dword ptr [esi], edi
sub edx, ebp
mov ebp, dword ptr [esi + 8]
add ebp, edx
mov dword ptr [esi + 8], ebp
mov dword ptr [ebx + 034h], ecx
loc_7ea0c0:
push eax
push esi
push ebx
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7ea0d3:
mov dword ptr [ebx], 8
jmp short loc_7ea0e7
loc_7ea0db:
mov ecx, dword ptr [esp + 048h]
mov edi, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 04Ch]
loc_7ea0e7:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ebx + 020h], eax
mov dword ptr [ebx + 01Ch], ebp
mov ebp, dword ptr [esi]
mov eax, edi
mov dword ptr [esi + 4], edx
mov edx, dword ptr [esi + 8]
sub eax, ebp
push 1
add edx, eax
push esi
mov dword ptr [esi + 8], edx
mov dword ptr [esi], edi
push ebx
mov dword ptr [ebx + 034h], ecx
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7ea11f:
mov ecx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 014h]
mov dword ptr [ebx + 020h], ecx
mov dword ptr [ebx + 01Ch], ebp
mov dword ptr [eax + 4], edx
push -3
jmp short loc_7ea14f
loc_7ea138:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [ebx + 020h], edx
push -2
loc_7ea145:
mov ecx, dword ptr [esp + 018h]
mov dword ptr [ebx + 01Ch], ebp
mov dword ptr [eax + 4], ecx
loc_7ea14f:
mov ecx, dword ptr [esp + 014h]
mov esi, dword ptr [eax]
mov edx, ecx
mov dword ptr [eax], ecx
sub edx, esi
loc_7ea15b:
mov ebp, dword ptr [eax + 8]
add ebp, edx
loc_7ea160:
mov ecx, dword ptr [esp + 04Ch]
push eax
mov dword ptr [eax + 8], ebp
push ebx
mov dword ptr [ebx + 034h], ecx
call near ptr sub_7eb120
add esp, 0Ch
pop edi
pop esi
pop ebp
pop ebx
add esp, 034h
ret
loc_7ea17c:
dd offset loc_7e95c4
dd offset loc_7e96b4
dd offset loc_7e9727
dd offset loc_7e9856
dd offset loc_7e98f4
dd offset loc_7e99dd
dd offset loc_7e9c32
dd offset loc_7ea074
dd offset loc_7ea0db
dd offset loc_7ea11f
loc_7ea1a4:
dd offset loc_7e9622
dd offset loc_7e9640
dd offset loc_7e969f
dd offset loc_7e9d53
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
