.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern __CxxThrowException@8:near
extern _eh_handler_5ed750:near
extern _vector___Xlen:near
extern sub_5e9850:near
extern sub_5eaea0:near
extern sub_5eb1e0:near
extern sub_5eb220:near
extern sub_5eb340:near
extern sub_5eb9d0:near
extern sub_5ec140:near
public sub_5ed750
public loc_5ed792
public loc_5ed7a9
public loc_5ed7bc
public loc_5ed7d1
public loc_5ed7f6
public loc_5ed7fe
public loc_5ed813
public loc_5ed830
public loc_5ed832
public loc_5ed83a
public loc_5ed84f
public loc_5ed860
public loc_5ed8df
public loc_5ed8f4
public loc_5ed903
public loc_5ed92a
public loc_5ed936
public loc_5ed93f
public loc_5ed9ca
public loc_5eda25
public loc_5eda38
.text segment byte public use32 'CODE'
sub_5ed750:
push ebp
mov ebp, esp
push -1
push offset _eh_handler_5ed750
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 010h
mov eax, dword ptr [ebp + 010h]
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov ebx, dword ptr [esi + 4]
test ebx, ebx
mov eax, dword ptr [eax + 8]
push edi
mov dword ptr [ebp - 010h], esp
mov dword ptr [ebp - 01Ch], ecx
mov dword ptr [ebp - 018h], edx
mov dword ptr [ebp - 014h], eax
jne short loc_5ed792
xor ecx, ecx
jmp short loc_5ed7a9
loc_5ed792:
mov ecx, dword ptr [esi + 0Ch]
sub ecx, ebx
mov eax, 02AAAAAABh
imul ecx
sar edx, 1
mov ecx, edx
shr ecx, 01Fh
add edx, ecx
mov ecx, edx
loc_5ed7a9:
mov edi, dword ptr [ebp + 0Ch]
test edi, edi
je near ptr loc_5eda38
test ebx, ebx
jne short loc_5ed7bc
xor edx, edx
jmp short loc_5ed7d1
loc_5ed7bc:
mov edx, dword ptr [esi + 8]
sub edx, ebx
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5ed7d1:
mov eax, 015555555h
sub eax, edx
cmp eax, edi
jae short loc_5ed7f6
mov ecx, esi
call near ptr _vector___Xlen
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 0Ch
loc_5ed7f6:
test ebx, ebx
jne short loc_5ed7fe
xor edx, edx
jmp short loc_5ed813
loc_5ed7fe:
mov edx, dword ptr [esi + 8]
sub edx, ebx
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5ed813:
add edx, edi
cmp ecx, edx
jae near ptr loc_5ed93f
mov eax, ecx
shr eax, 1
mov edx, 015555555h
sub edx, eax
cmp edx, ecx
jae short loc_5ed830
xor ecx, ecx
jmp short loc_5ed832
loc_5ed830:
add ecx, eax
loc_5ed832:
test ebx, ebx
jne short loc_5ed83a
xor edx, edx
jmp short loc_5ed84f
loc_5ed83a:
mov edx, dword ptr [esi + 8]
sub edx, ebx
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5ed84f:
add edx, edi
cmp ecx, edx
jae short loc_5ed860
mov ecx, esi
call near ptr sub_5e9850
mov ecx, eax
add ecx, edi
loc_5ed860:
lea ebx, [ecx + ecx*2]
shl ebx, 2
push ebx
call near ptr _Znwj
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [esi + 4]
add esp, 4
push edx
mov edx, dword ptr [ebp + 8]
push esi
push eax
push ecx
mov dword ptr [ebp + 010h], eax
mov eax, esp
mov dword ptr [eax], edx
push ecx
mov eax, esp
mov dword ptr [ebp - 4], 0
mov dword ptr [eax], ecx
call near ptr sub_5eaea0
mov ecx, dword ptr [ebp + 8]
add esp, 014h
push ecx
push esi
lea edx, [ebp - 01Ch]
push edx
push edi
push eax
mov dword ptr [ebp + 0Ch], eax
call near ptr sub_5eb340
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 0Ch]
add esp, 014h
push edx
lea eax, [edi + edi*2]
lea eax, [ecx + eax*4]
mov ecx, dword ptr [esi + 8]
push esi
push eax
push ecx
mov eax, esp
mov dword ptr [eax], ecx
push ecx
mov ecx, dword ptr [ebp + 8]
mov eax, esp
mov dword ptr [eax], ecx
call near ptr sub_5eaea0
mov ecx, dword ptr [esi + 4]
add esp, 014h
test ecx, ecx
jne short loc_5ed8df
xor edx, edx
jmp short loc_5ed8f4
loc_5ed8df:
mov edx, dword ptr [esi + 8]
sub edx, ecx
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5ed8f4:
add edi, edx
test ecx, ecx
je short loc_5ed903
push ecx
call near ptr _ZdlPv
add esp, 4
loc_5ed903:
mov eax, dword ptr [ebp + 010h]
lea ecx, [edi + edi*2]
add ebx, eax
lea edx, [eax + ecx*4]
mov dword ptr [esi + 0Ch], ebx
mov dword ptr [esi + 8], edx
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 0Ch
loc_5ed92a:
mov eax, dword ptr [ebp + 010h]
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ed936:
push 0
push 0
call near ptr __CxxThrowException@8
loc_5ed93f:
mov ecx, dword ptr [esi + 8]
mov ebx, dword ptr [ebp + 8]
mov edx, ecx
sub edx, ebx
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
cmp edx, edi
mov dword ptr [ebp + 010h], ecx
jae short loc_5ed9ca
lea eax, [edi + edi*2]
shl eax, 2
mov dword ptr [ebp + 8], eax
add eax, ebx
push eax
push ecx
mov eax, esp
mov dword ptr [ebp + 010h], esp
push ecx
mov dword ptr [eax], ecx
mov eax, esp
mov ecx, esi
mov dword ptr [ebp + 010h], esp
mov dword ptr [eax], ebx
call near ptr sub_5eb9d0
mov ecx, dword ptr [esi + 8]
lea edx, [ebp - 01Ch]
push edx
mov edx, ecx
sub edx, ebx
mov eax, 02AAAAAABh
imul edx
sar edx, 1
mov eax, edx
shr eax, 01Fh
add edx, eax
sub edi, edx
push edi
push ecx
mov ecx, esi
mov dword ptr [ebp - 4], 2
call near ptr sub_5ec140
mov edx, dword ptr [esi + 8]
mov ecx, dword ptr [ebp + 8]
add edx, ecx
mov dword ptr [esi + 8], edx
mov esi, edx
lea edx, [ebp - 01Ch]
push edx
push ecx
mov eax, esp
sub esi, ecx
mov dword ptr [eax], esi
jmp short loc_5eda25
loc_5ed9ca:
push ecx
push ecx
mov eax, esp
mov dword ptr [ebp + 8], esp
push ecx
mov dword ptr [eax], ecx
lea edi, [edi + edi*2]
shl edi, 2
sub ecx, edi
mov eax, esp
mov dword ptr [ebp + 8], esp
mov dword ptr [ebp + 8], ecx
mov dword ptr [eax], ecx
mov ecx, esi
call near ptr sub_5eb9d0
mov edx, dword ptr [ebp + 8]
mov dword ptr [esi + 8], eax
push ecx
mov ecx, dword ptr [ebp + 010h]
mov eax, esp
mov dword ptr [eax], ecx
mov dword ptr [ebp + 0Ch], esp
push ecx
mov eax, esp
mov dword ptr [ebp + 010h], esp
push ecx
mov dword ptr [eax], edx
mov eax, esp
mov dword ptr [eax], ebx
lea eax, [ebp + 8]
mov dword ptr [ebp + 8], esp
push eax
call near ptr sub_5eb220
add esp, 010h
lea ecx, [ebp - 01Ch]
push ecx
push ecx
mov eax, esp
add edi, ebx
mov dword ptr [eax], edi
loc_5eda25:
mov dword ptr [ebp + 8], esp
push ecx
mov eax, esp
mov dword ptr [eax], ebx
mov dword ptr [ebp + 8], esp
call near ptr sub_5eb1e0
add esp, 0Ch
loc_5eda38:
mov ecx, dword ptr [ebp - 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
