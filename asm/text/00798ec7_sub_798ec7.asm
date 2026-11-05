.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aSArrayDimens_0:byte
extern aSArrayDimens_1:byte
extern aSArrayDimensio:byte
extern aStmts:byte
extern sub_781f55:near
extern sub_78249a:near
extern sub_782733:near
extern sub_7921dc:near
extern sub_7923e2:near
extern sub_798e60:near
public sub_798ec7
public loc_798ee6
public loc_798ee9
public loc_798f11
public loc_798f13
public loc_798f38
public loc_798f3a
public loc_798f71
public loc_798f79
public loc_798f8e
public loc_798f90
public loc_798fc2
public loc_798fc9
public loc_798fcf
public loc_798fdd
public loc_79903a
public loc_799041
public loc_799050
public loc_79905f
public loc_799068
public loc_799074
public loc_799081
.text segment byte public use32 'CODE'
sub_798ec7:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
push esi
xor esi, esi
cmp dword ptr [ebp + 0Ch], esi
push edi
mov dword ptr [ebp - 4], ecx
mov dword ptr [ebp - 010h], esi
lea edi, [ebp - 010h]
je near ptr loc_799081
jmp short loc_798ee9
loc_798ee6:
mov edi, dword ptr [ebp - 014h]
loc_798ee9:
mov eax, dword ptr [ebp + 0Ch]
cmp dword ptr [eax + 8], esi
je near ptr loc_799074
push 014h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_798f11
push offset aStmts
push esi
push esi
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_798f13
loc_798f11:
xor eax, eax
loc_798f13:
cmp eax, esi
mov dword ptr [edi], eax
je near ptr loc_799074
push 030h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_798f38
push esi
push esi
push esi
push esi
mov ecx, eax
call near ptr sub_78249a
mov ebx, eax
jmp short loc_798f3a
loc_798f38:
xor ebx, ebx
loc_798f3a:
cmp ebx, esi
je near ptr loc_799074
mov eax, dword ptr [edi]
mov dword ptr [eax + 8], ebx
mov eax, dword ptr [edi]
add eax, 0Ch
cmp dword ptr [ebp + 8], esi
mov dword ptr [ebp - 014h], eax
mov dword ptr [ebp - 8], 1
mov dword ptr [ebp - 0Ch], esi
je short loc_798f71
push dword ptr [ebp + 8]
call near ptr sub_781f55
cmp eax, esi
mov dword ptr [ebx + 018h], eax
je near ptr loc_799074
loc_798f71:
mov eax, dword ptr [ebp + 0Ch]
mov edi, dword ptr [eax + 8]
jmp short loc_798fdd
loc_798f79:
push 018h
call near ptr _Znwj
cmp eax, esi
pop ecx
je short loc_798f8e
mov ecx, eax
call near ptr sub_782733
jmp short loc_798f90
loc_798f8e:
xor eax, eax
loc_798f90:
cmp eax, esi
je near ptr loc_799074
mov ecx, dword ptr [ebx + 018h]
mov dword ptr [eax + 010h], ecx
mov dword ptr [ebx + 018h], eax
mov ecx, dword ptr [edi + 0Ch]
cmp ecx, esi
lea esi, [eax + 014h]
je short loc_798fc2
push esi
push ecx
mov ecx, dword ptr [ebp - 4]
call near ptr sub_798e60
test eax, eax
jge short loc_798fcf
mov dword ptr [ebp - 0Ch], 0BF2h
jmp short loc_798fc9
loc_798fc2:
mov dword ptr [ebp - 0Ch], 0C00h
loc_798fc9:
mov dword ptr [esi], 1
loc_798fcf:
mov eax, dword ptr [esi]
imul eax, dword ptr [ebp - 8]
mov edi, dword ptr [edi + 8]
mov dword ptr [ebp - 8], eax
xor esi, esi
loc_798fdd:
cmp dword ptr [edi + 4], 2
jne short loc_798f79
push edi
call near ptr sub_781f55
cmp eax, esi
mov dword ptr [ebx + 014h], eax
je near ptr loc_799074
mov edx, dword ptr [ebp - 0Ch]
mov ecx, 0BF2h
sub edx, ecx
lea eax, [edi + 010h]
je short loc_79905f
sub edx, 0Eh
je short loc_799050
cmp dword ptr [ebp - 8], 1
jb short loc_799041
cmp dword ptr [ebp - 8], 010000h
ja short loc_799041
mov ecx, dword ptr [ebp - 4]
push 1
push ebx
call near ptr sub_7923e2
test eax, eax
jl short loc_799074
mov eax, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + 0Ch]
cmp eax, esi
mov dword ptr [ebp + 0Ch], eax
jne near ptr loc_798ee6
mov eax, dword ptr [ebp - 010h]
loc_79903a:
pop edi
pop esi
pop ebx
leave
ret 8
loc_799041:
push dword ptr [eax + 8]
push offset aSArrayDimensio
push 0BF3h
jmp short loc_799068
loc_799050:
push dword ptr [eax + 8]
push offset aSArrayDimens_0
push 0C00h
jmp short loc_799068
loc_79905f:
push dword ptr [eax + 8]
push offset aSArrayDimens_1
push ecx
loc_799068:
push eax
push dword ptr [ebp - 4]
call near ptr sub_7921dc
add esp, 014h
loc_799074:
mov ecx, dword ptr [ebp - 010h]
cmp ecx, esi
je short loc_799081
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_799081:
xor eax, eax
jmp short loc_79903a
.text ends
end
