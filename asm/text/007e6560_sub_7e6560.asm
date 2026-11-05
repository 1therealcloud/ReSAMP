.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCrcError:byte
extern aIdat:byte
extern aInvalidChunkTy:byte
extern aUnknownCritica:byte
extern sub_7d2830:near
extern sub_7d2e30:near
extern sub_7d3480:near
extern sub_7d3550:near
extern sub_7d3620:near
extern sub_7da850:near
extern sub_7debd0:near
extern sub_7dec70:near
public sub_7e6560
public loc_7e658f
public loc_7e65ab
public loc_7e65be
public loc_7e65d1
public loc_7e65e4
public loc_7e65f2
public loc_7e661e
public loc_7e6632
public loc_7e66ab
public loc_7e66b9
public loc_7e66c1
public loc_7e66ca
public loc_7e66da
public loc_7e66de
public loc_7e66ec
public loc_7e6715
public loc_7e6733
public loc_7e6755
public loc_7e675d
public loc_7e675f
public loc_7e67d2
public loc_7e67de
public loc_7e67f3
public loc_7e6801
.text segment byte public use32 'CODE'
sub_7e6560:
sub esp, 01Ch
push ebx
push esi
mov esi, dword ptr [esp + 028h]
push edi
xor edi, edi
mov eax, dword ptr [esi + 068h]
test al, 4
je short loc_7e658f
mov ecx, offset aIdat
lea edx, [esi + 011Ch]
mov edx, dword ptr [esi + 011Ch]
mov ebx, dword ptr [ecx]
cmp edx, ebx
je short loc_7e658f
or al, 8
mov dword ptr [esi + 068h], eax
loc_7e658f:
mov al, byte ptr [esi + 011Ch]
lea ebx, [esi + 011Ch]
cmp al, 029h
jb short loc_7e65e4
cmp al, 07Ah
ja short loc_7e65e4
cmp al, 05Ah
jbe short loc_7e65ab
cmp al, 061h
jb short loc_7e65e4
loc_7e65ab:
mov al, byte ptr [ebx + 1]
cmp al, 029h
jb short loc_7e65e4
cmp al, 07Ah
ja short loc_7e65e4
cmp al, 05Ah
jbe short loc_7e65be
cmp al, 061h
jb short loc_7e65e4
loc_7e65be:
mov al, byte ptr [ebx + 2]
cmp al, 029h
jb short loc_7e65e4
cmp al, 07Ah
ja short loc_7e65e4
cmp al, 05Ah
jbe short loc_7e65d1
cmp al, 061h
jb short loc_7e65e4
loc_7e65d1:
mov al, byte ptr [ebx + 3]
cmp al, 029h
jb short loc_7e65e4
cmp al, 07Ah
ja short loc_7e65e4
cmp al, 05Ah
jbe short loc_7e65f2
cmp al, 061h
jae short loc_7e65f2
loc_7e65e4:
push offset aInvalidChunkTy
push esi
call near ptr sub_7d3550
add esp, 8
loc_7e65f2:
test byte ptr [ebx], 020h
jne short loc_7e661e
push ebx
push esi
call near ptr sub_7d3480
add esp, 8
cmp eax, 3
je short loc_7e661e
mov eax, dword ptr [esi + 01CCh]
test eax, eax
jne short loc_7e661e
push offset aUnknownCritica
push esi
call near ptr sub_7d3550
add esp, 8
loc_7e661e:
mov eax, dword ptr [esi + 06Ch]
push ebp
test ah, ah
jns near ptr loc_7e66da
lea edx, [esp + 018h]
mov eax, ebx
sub edx, ebx
loc_7e6632:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_7e6632
mov ebx, dword ptr [esp + 038h]
push ebx
push esi
call near ptr sub_7debd0
push ebx
push eax
push esi
mov dword ptr [esp + 034h], eax
mov dword ptr [esp + 038h], ebx
mov ebp, eax
call near ptr sub_7da850
push ebx
push ebp
push esi
call near ptr sub_7d2e30
mov eax, dword ptr [esi + 01CCh]
add esp, 020h
test eax, eax
lea ecx, [esp + 018h]
je short loc_7e66b9
push ecx
push esi
call eax
add esp, 8
test eax, eax
jg short loc_7e66ca
mov cl, byte ptr [esi + 011Ch]
lea eax, [esi + 011Ch]
test cl, 020h
jne short loc_7e66ab
push eax
push esi
call near ptr sub_7d3480
add esp, 8
cmp eax, 3
je short loc_7e66ab
push offset aUnknownCritica
push esi
call near ptr sub_7d3550
add esp, 8
loc_7e66ab:
mov eax, dword ptr [esp + 034h]
lea edx, [esp + 018h]
push 1
push edx
push eax
jmp short loc_7e66c1
loc_7e66b9:
mov edx, dword ptr [esp + 034h]
push 1
push ecx
push edx
loc_7e66c1:
push esi
call near ptr sub_7d2830
add esp, 010h
loc_7e66ca:
mov eax, dword ptr [esp + 020h]
push eax
push esi
call near ptr sub_7dec70
add esp, 8
jmp short loc_7e66de
loc_7e66da:
mov edi, dword ptr [esp + 038h]
loc_7e66de:
mov eax, dword ptr [esi + 0B0h]
cmp edi, eax
mov dword ptr [esp + 034h], eax
jbe short loc_7e6715
loc_7e66ec:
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
mov eax, dword ptr [esp + 04Ch]
add esp, 018h
sub edi, eax
cmp edi, eax
ja short loc_7e66ec
loc_7e6715:
test edi, edi
pop ebp
je short loc_7e6733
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
loc_7e6733:
mov al, byte ptr [esi + 011Ch]
mov edi, 1
test al, 020h
je short loc_7e6755
mov ecx, dword ptr [esi + 06Ch]
and ecx, 0300h
cmp ecx, 0300h
jne short loc_7e675f
jmp short loc_7e675d
loc_7e6755:
mov eax, dword ptr [esi + 06Ch]
test ah, 8
je short loc_7e675f
loc_7e675d:
xor edi, edi
loc_7e675f:
lea edx, [esp + 0Ch]
push 4
push edx
push esi
call near ptr sub_7da850
add esp, 0Ch
test edi, edi
je near ptr loc_7e6801
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Dh]
mov edx, dword ptr [esp + 0Eh]
and eax, 0FFh
shl eax, 8
and ecx, 0FFh
mov edi, dword ptr [esi + 0110h]
add eax, ecx
mov ecx, dword ptr [esp + 0Fh]
shl eax, 8
and edx, 0FFh
and ecx, 0FFh
add eax, edx
xor edx, edx
shl eax, 8
add eax, ecx
cmp eax, edi
setne dl
mov eax, edx
test eax, eax
je short loc_7e6801
mov al, byte ptr [esi + 011Ch]
and al, 020h
je short loc_7e67d2
mov ecx, dword ptr [esi + 06Ch]
test ch, 2
je short loc_7e67de
loc_7e67d2:
test al, al
jne short loc_7e67f3
mov eax, dword ptr [esi + 06Ch]
test ah, 4
je short loc_7e67f3
loc_7e67de:
push offset aCrcError
push esi
call near ptr sub_7d3620
add esp, 8
pop edi
pop esi
pop ebx
add esp, 01Ch
ret
loc_7e67f3:
push offset aCrcError
push esi
call near ptr sub_7d3550
add esp, 8
loc_7e6801:
pop edi
pop esi
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
