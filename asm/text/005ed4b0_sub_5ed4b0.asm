.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern __CxxThrowException@8:near
extern _eh_handler_5ed4b0:near
extern sub_5eaaf0:near
extern sub_5eae70:near
extern sub_5eb1b0:near
extern sub_5eb310:near
extern sub_5eb990:near
extern sub_5ec110:near
extern sub_5ecbb0:near
public sub_5ed4b0
public loc_5ed4e6
public loc_5ed4ee
public loc_5ed501
public loc_5ed509
public loc_5ed52e
public loc_5ed536
public loc_5ed53e
public loc_5ed55b
public loc_5ed55d
public loc_5ed565
public loc_5ed56d
public loc_5ed57b
public loc_5ed583
public loc_5ed585
public loc_5ed605
public loc_5ed60d
public loc_5ed61f
public loc_5ed643
public loc_5ed64f
public loc_5ed658
public loc_5ed6ca
public loc_5ed727
public loc_5ed73a
.text segment byte public use32 'CODE'
sub_5ed4b0:
push ebp
mov ebp, esp
push -1
push offset _eh_handler_5ed4b0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0Ch
mov eax, dword ptr [ebp + 010h]
push ebx
push esi
mov esi, ecx
mov ecx, dword ptr [eax]
push edi
mov edi, dword ptr [esi + 4]
test edi, edi
mov dword ptr [ebp - 010h], esp
mov dword ptr [ebp + 010h], ecx
jne short loc_5ed4e6
xor eax, eax
jmp short loc_5ed4ee
loc_5ed4e6:
mov eax, dword ptr [esi + 0Ch]
sub eax, edi
sar eax, 2
loc_5ed4ee:
mov edx, dword ptr [ebp + 0Ch]
test edx, edx
je near ptr loc_5ed73a
test edi, edi
jne short loc_5ed501
xor ecx, ecx
jmp short loc_5ed509
loc_5ed501:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
sar ecx, 2
loc_5ed509:
mov ebx, 03FFFFFFFh
sub ebx, ecx
cmp ebx, edx
jae short loc_5ed52e
mov ecx, esi
call near ptr sub_5ecbb0
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 0Ch
loc_5ed52e:
test edi, edi
jne short loc_5ed536
xor ecx, ecx
jmp short loc_5ed53e
loc_5ed536:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
sar ecx, 2
loc_5ed53e:
add ecx, edx
cmp eax, ecx
jae near ptr loc_5ed658
mov ecx, eax
shr ecx, 1
mov ebx, 03FFFFFFFh
sub ebx, ecx
cmp ebx, eax
jae short loc_5ed55b
xor eax, eax
jmp short loc_5ed55d
loc_5ed55b:
add eax, ecx
loc_5ed55d:
test edi, edi
jne short loc_5ed565
xor ecx, ecx
jmp short loc_5ed56d
loc_5ed565:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
sar ecx, 2
loc_5ed56d:
add ecx, edx
cmp eax, ecx
jae short loc_5ed585
test edi, edi
jne short loc_5ed57b
xor eax, eax
jmp short loc_5ed583
loc_5ed57b:
mov eax, dword ptr [esi + 8]
sub eax, edi
sar eax, 2
loc_5ed583:
add eax, edx
loc_5ed585:
shl eax, 2
push eax
mov dword ptr [ebp - 014h], eax
call near ptr _Znwj
mov edx, dword ptr [ebp + 0Ch]
add esp, 4
push edx
mov edx, dword ptr [ebp + 8]
mov ebx, eax
mov eax, dword ptr [esi + 4]
push esi
push ebx
push ecx
mov ecx, esp
mov dword ptr [ecx], edx
push ecx
mov ecx, esp
mov dword ptr [ebp - 018h], ebx
mov dword ptr [ebp - 4], 0
mov dword ptr [ecx], eax
call near ptr sub_5eae70
mov edx, dword ptr [ebp + 0Ch]
add esp, 014h
mov edi, eax
mov eax, dword ptr [ebp + 0Ch]
push eax
push esi
lea ecx, [ebp + 010h]
push ecx
push edx
push edi
call near ptr sub_5eb310
mov edx, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ebp + 0Ch]
add esp, 014h
push edx
lea eax, [edi + eax*4]
push esi
push eax
push ecx
mov eax, esp
mov dword ptr [eax], ecx
push ecx
mov ecx, dword ptr [ebp + 8]
mov eax, esp
mov dword ptr [eax], ecx
call near ptr sub_5eae70
mov ecx, dword ptr [esi + 4]
add esp, 014h
test ecx, ecx
jne short loc_5ed605
xor eax, eax
jmp short loc_5ed60d
loc_5ed605:
mov eax, dword ptr [esi + 8]
sub eax, ecx
sar eax, 2
loc_5ed60d:
mov edi, dword ptr [ebp + 0Ch]
add edi, eax
test ecx, ecx
je short loc_5ed61f
push ecx
call near ptr _ZdlPv
add esp, 4
loc_5ed61f:
mov edx, dword ptr [ebp - 014h]
add edx, ebx
lea eax, [ebx + edi*4]
mov dword ptr [esi + 0Ch], edx
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 4], ebx
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 0Ch
loc_5ed643:
mov ecx, dword ptr [ebp - 018h]
push ecx
call near ptr _ZdlPv
add esp, 4
loc_5ed64f:
push 0
push 0
call near ptr __CxxThrowException@8
loc_5ed658:
mov ebx, dword ptr [esi + 8]
mov edi, dword ptr [ebp + 8]
mov eax, ebx
sub eax, edi
sar eax, 2
cmp eax, edx
jae short loc_5ed6ca
lea eax, [edx*4]
mov dword ptr [ebp + 8], eax
add eax, edi
push eax
push ecx
mov eax, esp
mov dword ptr [ebp - 018h], esp
push ecx
mov dword ptr [eax], ebx
mov eax, esp
mov ecx, esi
mov dword ptr [ebp - 018h], esp
mov dword ptr [eax], edi
call near ptr sub_5eb990
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ebp + 0Ch]
lea edx, [ebp + 010h]
push edx
mov edx, ecx
sub edx, edi
sar edx, 2
sub eax, edx
push eax
push ecx
mov ecx, esi
mov dword ptr [ebp - 4], 2
call near ptr sub_5ec110
mov ebx, dword ptr [esi + 8]
mov ecx, dword ptr [ebp + 8]
add ebx, ecx
lea eax, [ebp + 010h]
mov dword ptr [esi + 8], ebx
push eax
mov esi, ebx
push ecx
mov eax, esp
sub esi, ecx
mov dword ptr [eax], esi
jmp short loc_5ed727
loc_5ed6ca:
push ebx
push ecx
mov eax, esp
mov dword ptr [eax], ebx
mov dword ptr [ebp + 0Ch], esp
push ecx
shl edx, 2
mov ecx, esp
mov eax, ebx
sub eax, edx
mov dword ptr [ecx], eax
mov dword ptr [ebp + 0Ch], esp
mov ecx, esi
mov dword ptr [ebp + 8], edx
mov dword ptr [ebp + 0Ch], eax
call near ptr sub_5eb990
push ecx
mov dword ptr [esi + 8], eax
mov eax, esp
mov dword ptr [ebp - 018h], esp
push ecx
mov ecx, dword ptr [ebp + 0Ch]
mov dword ptr [eax], ebx
mov eax, esp
mov dword ptr [ebp - 018h], esp
push ecx
mov dword ptr [eax], ecx
mov eax, esp
lea edx, [ebp + 0Ch]
mov dword ptr [ebp + 0Ch], esp
push edx
mov dword ptr [eax], edi
call near ptr sub_5eb1b0
add esp, 010h
lea eax, [ebp + 010h]
push eax
push ecx
mov ecx, dword ptr [ebp + 8]
mov eax, esp
add ecx, edi
mov dword ptr [eax], ecx
loc_5ed727:
mov dword ptr [ebp + 0Ch], esp
push ecx
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [ebp + 0Ch], esp
call near ptr sub_5eaaf0
add esp, 0Ch
loc_5ed73a:
mov ecx, dword ptr [ebp - 0Ch]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret 0Ch
db 090h,090h,090h
.text ends
end
