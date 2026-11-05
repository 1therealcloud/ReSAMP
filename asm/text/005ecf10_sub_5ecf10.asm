.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern __CxxThrowException@8:near
extern _eh_handler_5ecf10:near
extern dummy_5EAE10:near
extern dummy_5EB2A0:near
extern dummy_5EB930:near
extern dummy_5EC070:near
extern sub_5eaaa0:near
extern sub_5eb140:near
extern sub_5ecab0:near
public sub_5ecf10
public loc_5ecf46
public loc_5ecf4e
public loc_5ecf61
public loc_5ecf69
public loc_5ecf8e
public loc_5ecf96
public loc_5ecf9e
public loc_5ecfbb
public loc_5ecfbd
public loc_5ecfc5
public loc_5ecfcd
public loc_5ecfdb
public loc_5ecfe3
public loc_5ecfe5
public loc_5ed065
public loc_5ed06d
public loc_5ed07f
public loc_5ed0a3
public loc_5ed0af
public loc_5ed0b8
public loc_5ed12a
public loc_5ed187
public loc_5ed19a
.text segment byte public use32 'CODE'
sub_5ecf10:
push ebp
mov ebp, esp
push -1
push offset _eh_handler_5ecf10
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
jne short loc_5ecf46
xor eax, eax
jmp short loc_5ecf4e
loc_5ecf46:
mov eax, dword ptr [esi + 0Ch]
sub eax, edi
sar eax, 2
loc_5ecf4e:
mov edx, dword ptr [ebp + 0Ch]
test edx, edx
je near ptr loc_5ed19a
test edi, edi
jne short loc_5ecf61
xor ecx, ecx
jmp short loc_5ecf69
loc_5ecf61:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
sar ecx, 2
loc_5ecf69:
mov ebx, 03FFFFFFFh
sub ebx, ecx
cmp ebx, edx
jae short loc_5ecf8e
mov ecx, esi
call near ptr sub_5ecab0
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 0Ch
loc_5ecf8e:
test edi, edi
jne short loc_5ecf96
xor ecx, ecx
jmp short loc_5ecf9e
loc_5ecf96:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
sar ecx, 2
loc_5ecf9e:
add ecx, edx
cmp eax, ecx
jae near ptr loc_5ed0b8
mov ecx, eax
shr ecx, 1
mov ebx, 03FFFFFFFh
sub ebx, ecx
cmp ebx, eax
jae short loc_5ecfbb
xor eax, eax
jmp short loc_5ecfbd
loc_5ecfbb:
add eax, ecx
loc_5ecfbd:
test edi, edi
jne short loc_5ecfc5
xor ecx, ecx
jmp short loc_5ecfcd
loc_5ecfc5:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
sar ecx, 2
loc_5ecfcd:
add ecx, edx
cmp eax, ecx
jae short loc_5ecfe5
test edi, edi
jne short loc_5ecfdb
xor eax, eax
jmp short loc_5ecfe3
loc_5ecfdb:
mov eax, dword ptr [esi + 8]
sub eax, edi
sar eax, 2
loc_5ecfe3:
add eax, edx
loc_5ecfe5:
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
call near ptr dummy_5EAE10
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
call near ptr dummy_5EB2A0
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
call near ptr dummy_5EAE10
mov ecx, dword ptr [esi + 4]
add esp, 014h
test ecx, ecx
jne short loc_5ed065
xor eax, eax
jmp short loc_5ed06d
loc_5ed065:
mov eax, dword ptr [esi + 8]
sub eax, ecx
sar eax, 2
loc_5ed06d:
mov edi, dword ptr [ebp + 0Ch]
add edi, eax
test ecx, ecx
je short loc_5ed07f
push ecx
call near ptr _ZdlPv
add esp, 4
loc_5ed07f:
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
loc_5ed0a3:
mov ecx, dword ptr [ebp - 018h]
push ecx
call near ptr _ZdlPv
add esp, 4
loc_5ed0af:
push 0
push 0
call near ptr __CxxThrowException@8
loc_5ed0b8:
mov ebx, dword ptr [esi + 8]
mov edi, dword ptr [ebp + 8]
mov eax, ebx
sub eax, edi
sar eax, 2
cmp eax, edx
jae short loc_5ed12a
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
call near ptr dummy_5EB930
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
call near ptr dummy_5EC070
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
jmp short loc_5ed187
loc_5ed12a:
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
call near ptr dummy_5EB930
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
call near ptr sub_5eb140
add esp, 010h
lea eax, [ebp + 010h]
push eax
push ecx
mov ecx, dword ptr [ebp + 8]
mov eax, esp
add ecx, edi
mov dword ptr [eax], ecx
loc_5ed187:
mov dword ptr [ebp + 0Ch], esp
push ecx
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [ebp + 0Ch], esp
call near ptr sub_5eaaa0
add esp, 0Ch
loc_5ed19a:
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
