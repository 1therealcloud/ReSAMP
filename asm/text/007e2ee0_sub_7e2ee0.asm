.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aDuplicateChrmC:byte
extern aIgnoringInco_0:byte
extern aIncorrectChrmC:byte
extern aInvalidChrmAft:byte
extern aInvalidChrmB_0:byte
extern aInvalidChrmG_0:byte
extern aInvalidChrmR_0:byte
extern aInvalidChrmW_0:byte
extern aMissingIhdrB_3:byte
extern aMissingPlteB_0:byte
extern sub_7d1870:near
extern sub_7d1ae0:near
extern sub_7d2e30:near
extern sub_7d34f0:near
extern sub_7d3510:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7e1aa0:near
extern sub_7e1bf0:near
extern unk_858c14:byte
public sub_7e2ee0
public loc_7e2f05
public loc_7e2f08
public loc_7e2f31
public loc_7e2f5a
public loc_7e2f77
public loc_7e2f9a
public loc_7e2fae
public loc_7e2fc4
public loc_7e2fec
public loc_7e3015
public loc_7e3032
public loc_7e3055
public loc_7e3069
public loc_7e307f
public loc_7e3093
public loc_7e30cf
public loc_7e30f8
public loc_7e3115
public loc_7e3138
public loc_7e314c
public loc_7e3162
public loc_7e35b8
public loc_7e35c6
public loc_7e35d9
public loc_7e364d
public loc_7e366b
public loc_7e368c
public loc_7e36b9
public loc_7e36d2
public loc_7e36f5
public loc_7e3709
public loc_7e371f
public loc_7e3740
public loc_7e376d
public loc_7e3786
public loc_7e37a9
public loc_7e37bd
public loc_7e37d3
public loc_7e37f4
public loc_7e3821
public loc_7e383a
public loc_7e3859
public loc_7e3865
public loc_7e387b
public loc_7e3889
.text segment byte public use32 'CODE'
sub_7e2ee0:
sub esp, 020h
mov ecx, dword ptr [esp + 028h]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 030h]
push edi
mov eax, dword ptr [esi + 068h]
test al, 1
jne near ptr loc_7e2fc4
push offset aMissingIhdrB_3
push esi
call near ptr sub_7d34f0
loc_7e2f05:
add esp, 8
loc_7e2f08:
mov edi, dword ptr [esp + 03Ch]
cmp edi, 020h
je near ptr loc_7e3162
push offset aIncorrectChrmC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 038h], eax
jbe short loc_7e2f5a
loc_7e2f31:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 050h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e2f31
loc_7e2f5a:
test edi, edi
je short loc_7e2f77
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e2f77:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je near ptr loc_7e3889
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e2f9a
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e2fae
loc_7e2f9a:
test al, al
jne near ptr loc_7e387b
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je near ptr loc_7e387b
loc_7e2fae:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7e2fc4:
test al, 4
je near ptr loc_7e307f
push offset aInvalidChrmAft
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 044h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 038h], eax
jbe short loc_7e3015
loc_7e2fec:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 050h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e2fec
loc_7e3015:
test edi, edi
je short loc_7e3032
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e3032:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je near ptr loc_7e3889
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e3055
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e3069
loc_7e3055:
test al, al
jne near ptr loc_7e387b
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je near ptr loc_7e387b
loc_7e3069:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7e307f:
test al, 2
je short loc_7e3093
push offset aMissingPlteB_0
push esi
call near ptr sub_7d3510
jmp near ptr loc_7e2f05
loc_7e3093:
test ecx, ecx
je near ptr loc_7e2f08
mov eax, dword ptr [ecx + 8]
test al, 4
je near ptr loc_7e2f08
test ah, 8
jne near ptr loc_7e2f08
push offset aDuplicateChrmC
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, dword ptr [esp + 044h]
add esp, 8
cmp edi, eax
mov dword ptr [esp + 038h], eax
jbe short loc_7e30f8
loc_7e30cf:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 050h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e30cf
loc_7e30f8:
test edi, edi
je short loc_7e3115
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e3115:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je near ptr loc_7e3889
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e3138
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e314c
loc_7e3138:
test al, al
jne near ptr loc_7e387b
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je near ptr loc_7e387b
loc_7e314c:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7e3162:
lea eax, [esp + 028h]
push 4
push eax
push esi
call near ptr sub_7da850
lea ecx, [esp + 034h]
push 4
push ecx
push esi
call near ptr sub_7d2e30
mov edi, dword ptr [esp + 040h]
mov edx, dword ptr [esp + 041h]
mov eax, dword ptr [esp + 042h]
and edi, 0FFh
mov ecx, dword ptr [esp + 043h]
and edx, 0FFh
shl edi, 8
add edi, edx
and eax, 0FFh
shl edi, 8
add edi, eax
and ecx, 0FFh
shl edi, 8
lea edx, [esp + 040h]
push 4
add edi, ecx
push edx
push esi
mov dword ptr [esp + 03Ch], edi
call near ptr sub_7da850
lea eax, [esp + 04Ch]
push 4
push eax
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 059h]
mov edx, dword ptr [esp + 05Ah]
and eax, 0FFh
shl eax, 8
and ecx, 0FFh
and edx, 0FFh
add eax, ecx
mov ecx, dword ptr [esp + 05Bh]
shl eax, 8
add eax, edx
and ecx, 0FFh
shl eax, 8
add esp, 030h
add eax, ecx
cmp edi, 013880h
mov dword ptr [esp + 014h], eax
jg near ptr loc_7e37d3
cmp eax, 013880h
jg near ptr loc_7e37d3
add eax, edi
cmp eax, 0186A0h
jg near ptr loc_7e37d3
lea edx, [esp + 028h]
push 4
push edx
push esi
call near ptr sub_7da850
lea eax, [esp + 034h]
push 4
push eax
push esi
call near ptr sub_7d2e30
mov edi, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 041h]
mov edx, dword ptr [esp + 042h]
and edi, 0FFh
mov eax, dword ptr [esp + 043h]
and ecx, 0FFh
shl edi, 8
add edi, ecx
and edx, 0FFh
shl edi, 8
add edi, edx
and eax, 0FFh
shl edi, 8
lea ecx, [esp + 040h]
push 4
add edi, eax
push ecx
push esi
mov dword ptr [esp + 034h], edi
call near ptr sub_7da850
lea edx, [esp + 04Ch]
push 4
push edx
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 059h]
mov edx, dword ptr [esp + 05Ah]
and eax, 0FFh
shl eax, 8
and ecx, 0FFh
and edx, 0FFh
add eax, ecx
mov ecx, dword ptr [esp + 05Bh]
shl eax, 8
add eax, edx
and ecx, 0FFh
shl eax, 8
add esp, 030h
add eax, ecx
cmp edi, 013880h
mov dword ptr [esp + 034h], eax
jg near ptr loc_7e371f
cmp eax, 013880h
jg near ptr loc_7e371f
add eax, edi
cmp eax, 0186A0h
jg near ptr loc_7e371f
lea edx, [esp + 028h]
push 4
push edx
push esi
call near ptr sub_7da850
lea eax, [esp + 034h]
push 4
push eax
push esi
call near ptr sub_7d2e30
mov ebx, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 041h]
mov edx, dword ptr [esp + 042h]
and ebx, 0FFh
mov eax, dword ptr [esp + 043h]
and ecx, 0FFh
shl ebx, 8
add ebx, ecx
and edx, 0FFh
shl ebx, 8
add ebx, edx
and eax, 0FFh
shl ebx, 8
lea ecx, [esp + 040h]
push 4
add ebx, eax
push ecx
push esi
mov dword ptr [esp + 040h], ebx
call near ptr sub_7da850
lea edx, [esp + 04Ch]
push 4
push edx
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 059h]
mov edx, dword ptr [esp + 05Ah]
and eax, 0FFh
shl eax, 8
and ecx, 0FFh
and edx, 0FFh
add eax, ecx
mov ecx, dword ptr [esp + 05Bh]
shl eax, 8
add eax, edx
and ecx, 0FFh
shl eax, 8
add esp, 030h
add eax, ecx
cmp ebx, 013880h
mov dword ptr [esp + 03Ch], eax
jg near ptr loc_7e366b
cmp eax, 013880h
jg near ptr loc_7e366b
add eax, ebx
cmp eax, 0186A0h
jg near ptr loc_7e366b
lea edx, [esp + 028h]
push 4
push edx
push esi
call near ptr sub_7da850
lea eax, [esp + 034h]
push 4
push eax
push esi
call near ptr sub_7d2e30
mov edi, dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 041h]
mov edx, dword ptr [esp + 042h]
and edi, 0FFh
mov eax, dword ptr [esp + 043h]
and ecx, 0FFh
shl edi, 8
add edi, ecx
and edx, 0FFh
shl edi, 8
add edi, edx
and eax, 0FFh
shl edi, 8
lea ecx, [esp + 040h]
push 4
add edi, eax
push ecx
push esi
mov dword ptr [esp + 044h], edi
call near ptr sub_7da850
lea edx, [esp + 04Ch]
push 4
push edx
push esi
call near ptr sub_7d2e30
mov ebp, dword ptr [esp + 058h]
mov eax, dword ptr [esp + 059h]
mov ecx, dword ptr [esp + 05Ah]
and ebp, 0FFh
mov edx, dword ptr [esp + 05Bh]
and eax, 0FFh
shl ebp, 8
add ebp, eax
and ecx, 0FFh
shl ebp, 8
add ebp, ecx
and edx, 0FFh
shl ebp, 8
add esp, 030h
add ebp, edx
cmp edi, 013880h
mov dword ptr [esp + 024h], ebp
jg near ptr loc_7e364d
cmp ebp, 013880h
jg near ptr loc_7e364d
lea eax, [edi + ebp*1]
cmp eax, 0186A0h
jg near ptr loc_7e364d
fild dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 038h]
fmul dword ptr ds:[unk_858c14]
fild dword ptr [esp + 014h]
mov eax, dword ptr [ecx + 8]
test ah, 8
fmul dword ptr ds:[unk_858c14]
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858c14]
fild dword ptr [esp + 034h]
fmul dword ptr ds:[unk_858c14]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c14]
fild dword ptr [esp + 03Ch]
fmul dword ptr ds:[unk_858c14]
fild dword ptr [esp + 020h]
fmul dword ptr ds:[unk_858c14]
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858c14]
fstp dword ptr [esp + 024h]
je near ptr loc_7e35d9
mov edx, dword ptr [esp + 018h]
fstp st(0)
fstp st(0)
lea eax, [edx - 07A26h]
fstp st(0)
cdq
fstp st(0)
xor eax, edx
fstp st(0)
sub eax, edx
fstp st(0)
cmp eax, 03E8h
fstp st(0)
jg near ptr loc_7e35b8
mov eax, dword ptr [esp + 014h]
add eax, 0FFFF7F7Ch
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e35b8
mov ecx, dword ptr [esp + 010h]
lea eax, [ecx - 0FA00h]
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e35b8
mov edx, dword ptr [esp + 034h]
lea eax, [edx - 080E8h]
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e35b8
lea eax, [ebx - 07530h]
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e35b8
mov eax, dword ptr [esp + 03Ch]
add eax, 0FFFF15A0h
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e35b8
lea eax, [edi - 03A98h]
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jg short loc_7e35b8
lea eax, [ebp - 01770h]
cdq
xor eax, edx
sub eax, edx
cmp eax, 03E8h
jle short loc_7e35c6
loc_7e35b8:
push offset aIgnoringInco_0
push esi
call near ptr sub_7d3510
add esp, 8
loc_7e35c6:
push 0
push esi
call near ptr sub_7e1aa0
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7e35d9:
fld dword ptr [esp + 024h]
sub esp, 040h
mov ecx, dword ptr [esp + 078h]
fstp qword ptr [esp + 038h]
fstp qword ptr [esp + 030h]
fstp qword ptr [esp + 028h]
fstp qword ptr [esp + 020h]
fstp qword ptr [esp + 018h]
fstp qword ptr [esp + 010h]
fstp qword ptr [esp + 8]
fstp qword ptr [esp]
push ecx
push esi
call near ptr sub_7d1870
mov edx, dword ptr [esp + 084h]
mov eax, dword ptr [esp + 07Ch]
mov ecx, dword ptr [esp + 058h]
push ebp
push edi
push edx
mov edx, dword ptr [esp + 068h]
push ebx
push eax
mov eax, dword ptr [esp + 074h]
push ecx
mov ecx, dword ptr [esp + 098h]
push edx
push eax
push ecx
push esi
call near ptr sub_7d1ae0
add esp, 070h
push 0
push esi
call near ptr sub_7e1aa0
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7e364d:
push offset aInvalidChrmB_0
push esi
call near ptr sub_7d3510
push 0
push esi
call near ptr sub_7e1aa0
add esp, 010h
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7e366b:
push offset aInvalidChrmG_0
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, 8
add esp, 8
cmp eax, edi
mov dword ptr [esp + 038h], eax
jae short loc_7e36b9
loc_7e368c:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 050h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e368c
test edi, edi
je short loc_7e36d2
loc_7e36b9:
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e36d2:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je near ptr loc_7e3889
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e36f5
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e3709
loc_7e36f5:
test al, al
jne near ptr loc_7e387b
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je near ptr loc_7e387b
loc_7e3709:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7e371f:
push offset aInvalidChrmR_0
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, 010h
add esp, 8
cmp eax, edi
mov dword ptr [esp + 038h], eax
jae short loc_7e376d
loc_7e3740:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 050h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e3740
test edi, edi
je short loc_7e3786
loc_7e376d:
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e3786:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je near ptr loc_7e3889
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e37a9
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e37bd
loc_7e37a9:
test al, al
jne near ptr loc_7e387b
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je near ptr loc_7e387b
loc_7e37bd:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7e37d3:
push offset aInvalidChrmW_0
push esi
call near ptr sub_7d3510
mov eax, dword ptr [esi + 0B0h]
mov edi, 018h
add esp, 8
cmp eax, edi
mov dword ptr [esp + 038h], eax
jae short loc_7e3821
loc_7e37f4:
mov ebx, dword ptr [esi + 0B0h]
mov ebp, dword ptr [esi + 0ACh]
push ebx
push ebp
push esi
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esp + 050h]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e37f4
test edi, edi
je short loc_7e383a
loc_7e3821:
mov ebx, dword ptr [esi + 0ACh]
push edi
push ebx
push esi
call near ptr sub_7da850
push edi
push ebx
push esi
call near ptr sub_7d2e30
add esp, 018h
loc_7e383a:
push esi
call near ptr sub_7e1bf0
add esp, 4
test eax, eax
je short loc_7e3889
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e3859
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e3865
loc_7e3859:
test al, al
jne short loc_7e387b
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e387b
loc_7e3865:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
loc_7e387b:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
loc_7e3889:
pop edi
pop esi
pop ebp
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
