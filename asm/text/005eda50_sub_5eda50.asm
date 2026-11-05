.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern __CxxThrowException@8:near
extern _eh_handler_5eda50:near
extern sub_5eab10:near
extern sub_5eaee0:near
extern sub_5eb260:near
extern sub_5eb390:near
extern sub_5eba00:near
extern sub_5ec1b0:near
extern sub_5eccb0:near
public sub_5eda50
public loc_5eda86
public loc_5eda8e
public loc_5edaa1
public loc_5edaa9
public loc_5edace
public loc_5edad6
public loc_5edade
public loc_5edafb
public loc_5edafd
public loc_5edb05
public loc_5edb0d
public loc_5edb1b
public loc_5edb23
public loc_5edb25
public loc_5edba5
public loc_5edbad
public loc_5edbbf
public loc_5edbe3
public loc_5edbef
public loc_5edbf8
public loc_5edc6a
public loc_5edcc7
public loc_5edcda
.text segment byte public use32 'CODE'
sub_5eda50:
push ebp
mov ebp, esp
push -1
push offset _eh_handler_5eda50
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
jne short loc_5eda86
xor eax, eax
jmp short loc_5eda8e
loc_5eda86:
mov eax, dword ptr [esi + 0Ch]
sub eax, edi
sar eax, 2
loc_5eda8e:
mov edx, dword ptr [ebp + 0Ch]
test edx, edx
je near ptr loc_5edcda
test edi, edi
jne short loc_5edaa1
xor ecx, ecx
jmp short loc_5edaa9
loc_5edaa1:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
sar ecx, 2
loc_5edaa9:
mov ebx, 03FFFFFFFh
sub ebx, ecx
cmp ebx, edx
jae short loc_5edace
mov ecx, esi
call near ptr sub_5eccb0
mov ecx, dword ptr [ebp - 0Ch]
mov dword ptr fs:[0], ecx
pop edi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret 0Ch
loc_5edace:
test edi, edi
jne short loc_5edad6
xor ecx, ecx
jmp short loc_5edade
loc_5edad6:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
sar ecx, 2
loc_5edade:
add ecx, edx
cmp eax, ecx
jae near ptr loc_5edbf8
mov ecx, eax
shr ecx, 1
mov ebx, 03FFFFFFFh
sub ebx, ecx
cmp ebx, eax
jae short loc_5edafb
xor eax, eax
jmp short loc_5edafd
loc_5edafb:
add eax, ecx
loc_5edafd:
test edi, edi
jne short loc_5edb05
xor ecx, ecx
jmp short loc_5edb0d
loc_5edb05:
mov ecx, dword ptr [esi + 8]
sub ecx, edi
sar ecx, 2
loc_5edb0d:
add ecx, edx
cmp eax, ecx
jae short loc_5edb25
test edi, edi
jne short loc_5edb1b
xor eax, eax
jmp short loc_5edb23
loc_5edb1b:
mov eax, dword ptr [esi + 8]
sub eax, edi
sar eax, 2
loc_5edb23:
add eax, edx
loc_5edb25:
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
call near ptr sub_5eaee0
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
call near ptr sub_5eb390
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
call near ptr sub_5eaee0
mov ecx, dword ptr [esi + 4]
add esp, 014h
test ecx, ecx
jne short loc_5edba5
xor eax, eax
jmp short loc_5edbad
loc_5edba5:
mov eax, dword ptr [esi + 8]
sub eax, ecx
sar eax, 2
loc_5edbad:
mov edi, dword ptr [ebp + 0Ch]
add edi, eax
test ecx, ecx
je short loc_5edbbf
push ecx
call near ptr _ZdlPv
add esp, 4
loc_5edbbf:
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
loc_5edbe3:
mov ecx, dword ptr [ebp - 018h]
push ecx
call near ptr _ZdlPv
add esp, 4
loc_5edbef:
push 0
push 0
call near ptr __CxxThrowException@8
loc_5edbf8:
mov ebx, dword ptr [esi + 8]
mov edi, dword ptr [ebp + 8]
mov eax, ebx
sub eax, edi
sar eax, 2
cmp eax, edx
jae short loc_5edc6a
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
call near ptr sub_5eba00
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
call near ptr sub_5ec1b0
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
jmp short loc_5edcc7
loc_5edc6a:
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
call near ptr sub_5eba00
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
call near ptr sub_5eb260
add esp, 010h
lea eax, [ebp + 010h]
push eax
push ecx
mov ecx, dword ptr [ebp + 8]
mov eax, esp
add ecx, edi
mov dword ptr [eax], ecx
loc_5edcc7:
mov dword ptr [ebp + 0Ch], esp
push ecx
mov eax, esp
mov dword ptr [eax], edi
mov dword ptr [ebp + 0Ch], esp
call near ptr sub_5eab10
add esp, 0Ch
loc_5edcda:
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
