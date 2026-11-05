.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern __CxxThrowException@8:near
extern _eh_handler_5ed1b0:near
extern sub_5e9800:near
extern sub_5eaac0:near
extern sub_5eae40:near
extern sub_5eb170:near
extern sub_5eb2e0:near
extern sub_5eb960:near
extern sub_5ec0e0:near
extern sub_5ecb30:near
public sub_5ed1b0
public loc_5ed1eb
public loc_5ed203
public loc_5ed216
public loc_5ed22c
public loc_5ed251
public loc_5ed259
public loc_5ed26f
public loc_5ed28c
public loc_5ed28e
public loc_5ed296
public loc_5ed2ac
public loc_5ed2bd
public loc_5ed33c
public loc_5ed352
public loc_5ed361
public loc_5ed388
public loc_5ed394
public loc_5ed39d
public loc_5ed42a
public loc_5ed485
public loc_5ed498
.text segment byte public use32 'CODE'
sub_5ed1b0:
push ebp
mov ebp, esp
push -1
push offset _eh_handler_5ed1b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push ebx
push esi
mov esi, dword ptr [ebp + 010h]
push edi
mov ebx, ecx
mov ecx, 5
lea edi, [ebp - 024h]
rep movsd
mov edi, dword ptr [ebx + 4]
test edi, edi
mov dword ptr [ebp - 010h], esp
jne short loc_5ed1eb
xor ecx, ecx
jmp short loc_5ed203
loc_5ed1eb:
mov ecx, dword ptr [ebx + 0Ch]
sub ecx, edi
mov eax, 066666667h
imul ecx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
mov ecx, edx
loc_5ed203:
mov esi, dword ptr [ebp + 0Ch]
test esi, esi
je near ptr loc_5ed498
test edi, edi
jne short loc_5ed216
xor edx, edx
jmp short loc_5ed22c
loc_5ed216:
mov edx, dword ptr [ebx + 8]
sub edx, edi
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5ed22c:
mov eax, 0CCCCCCCh
sub eax, edx
cmp eax, esi
jae short loc_5ed251
mov ecx, ebx
call near ptr sub_5ecb30
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 0Ch
loc_5ed251:
test edi, edi
jne short loc_5ed259
xor edx, edx
jmp short loc_5ed26f
loc_5ed259:
mov edx, dword ptr [ebx + 8]
sub edx, edi
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5ed26f:
add edx, esi
cmp ecx, edx
jae near ptr loc_5ed39d
mov eax, ecx
shr eax, 1
mov edx, 0CCCCCCCh
sub edx, eax
cmp edx, ecx
jae short loc_5ed28c
xor ecx, ecx
jmp short loc_5ed28e
loc_5ed28c:
add ecx, eax
loc_5ed28e:
test edi, edi
jne short loc_5ed296
xor edx, edx
jmp short loc_5ed2ac
loc_5ed296:
mov edx, dword ptr [ebx + 8]
sub edx, edi
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5ed2ac:
add edx, esi
cmp ecx, edx
jae short loc_5ed2bd
mov ecx, ebx
call near ptr sub_5e9800
mov ecx, eax
add ecx, esi
loc_5ed2bd:
lea edi, [ecx + ecx*4]
shl edi, 2
push edi
call near ptr _Znwj
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [ebx + 4]
add esp, 4
push edx
mov edx, dword ptr [ebp + 8]
push ebx
push eax
push ecx
mov dword ptr [ebp + 010h], eax
mov eax, esp
mov dword ptr [eax], edx
push ecx
mov eax, esp
mov dword ptr [ebp - 4], 0
mov dword ptr [eax], ecx
call near ptr sub_5eae40
mov ecx, dword ptr [ebp + 8]
add esp, 014h
push ecx
push ebx
lea edx, [ebp - 024h]
push edx
push esi
push eax
mov dword ptr [ebp + 0Ch], eax
call near ptr sub_5eb2e0
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp + 0Ch]
add esp, 014h
push edx
lea eax, [esi + esi*4]
lea eax, [ecx + eax*4]
mov ecx, dword ptr [ebx + 8]
push ebx
push eax
push ecx
mov eax, esp
mov dword ptr [eax], ecx
push ecx
mov ecx, dword ptr [ebp + 8]
mov eax, esp
mov dword ptr [eax], ecx
call near ptr sub_5eae40
mov ecx, dword ptr [ebx + 4]
add esp, 014h
test ecx, ecx
jne short loc_5ed33c
xor edx, edx
jmp short loc_5ed352
loc_5ed33c:
mov edx, dword ptr [ebx + 8]
sub edx, ecx
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
loc_5ed352:
add esi, edx
test ecx, ecx
je short loc_5ed361
push ecx
call near ptr _ZdlPv
add esp, 4
loc_5ed361:
mov eax, dword ptr [ebp + 010h]
lea ecx, [esi + esi*4]
add edi, eax
lea edx, [eax + ecx*4]
mov dword ptr [ebx + 0Ch], edi
mov dword ptr [ebx + 8], edx
mov dword ptr [ebx + 4], eax
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 0Ch
loc_5ed388:
mov eax, dword ptr [ebp + 010h]
push eax
call near ptr _ZdlPv
add esp, 4
loc_5ed394:
push 0
push 0
call near ptr __CxxThrowException@8
loc_5ed39d:
mov ecx, dword ptr [ebx + 8]
mov edi, dword ptr [ebp + 8]
mov edx, ecx
sub edx, edi
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
cmp edx, esi
mov dword ptr [ebp + 010h], ecx
jae short loc_5ed42a
lea eax, [esi + esi*4]
shl eax, 2
mov dword ptr [ebp + 8], eax
add eax, edi
push eax
push ecx
mov eax, esp
mov dword ptr [ebp + 010h], esp
push ecx
mov dword ptr [eax], ecx
mov eax, esp
mov ecx, ebx
mov dword ptr [ebp + 010h], esp
mov dword ptr [eax], edi
call near ptr sub_5eb960
mov ecx, dword ptr [ebx + 8]
lea edx, [ebp - 024h]
push edx
mov edx, ecx
sub edx, edi
mov eax, 066666667h
imul edx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
sub esi, edx
push esi
push ecx
mov ecx, ebx
mov dword ptr [ebp - 4], 2
call near ptr sub_5ec0e0
mov edx, dword ptr [ebx + 8]
mov ecx, dword ptr [ebp + 8]
add edx, ecx
mov dword ptr [ebx + 8], edx
mov ebx, edx
lea edx, [ebp - 024h]
push edx
push ecx
mov eax, esp
sub ebx, ecx
mov dword ptr [eax], ebx
jmp short loc_5ed485
loc_5ed42a:
push ecx
push ecx
mov eax, esp
mov dword ptr [ebp + 8], esp
push ecx
mov dword ptr [eax], ecx
lea esi, [esi + esi*4]
shl esi, 2
sub ecx, esi
mov eax, esp
mov dword ptr [ebp + 8], esp
mov dword ptr [ebp + 8], ecx
mov dword ptr [eax], ecx
mov ecx, ebx
call near ptr sub_5eb960
mov edx, dword ptr [ebp + 8]
mov dword ptr [ebx + 8], eax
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
mov dword ptr [eax], edi
lea eax, [ebp + 8]
mov dword ptr [ebp + 8], esp
push eax
call near ptr sub_5eb170
add esp, 010h
lea ecx, [ebp - 024h]
push ecx
push ecx
mov eax, esp
add esi, edi
mov dword ptr [eax], esi
loc_5ed485:
mov dword ptr [ebp + 8], esp
push ecx
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [ebp + 8], esp
call near ptr sub_5eaac0
add esp, 0Ch
loc_5ed498:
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
