.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z:near
extern sub_7aea96:near
public sub_7b0d9c
public loc_7b0db7
public loc_7b0e12
public loc_7b0e15
public loc_7b0e43
public loc_7b0e6e
public loc_7b0e94
public loc_7b0e97
public loc_7b0ebc
public loc_7b0ed5
public loc_7b0ef8
public loc_7b0eff
public loc_7b0f02
public loc_7b0f7f
public loc_7b0f8b
public loc_7b0fa0
public loc_7b0fa7
public loc_7b0fc3
public loc_7b1002
public loc_7b1005
public loc_7b1021
public loc_7b102f
public loc_7b105a
public loc_7b1065
public loc_7b1082
public loc_7b1094
public loc_7b10c5
public loc_7b10d1
public loc_7b10e0
public loc_7b10e3
public loc_7b1100
public loc_7b1103
public loc_7b1106
public loc_7b1140
public loc_7b1160
public loc_7b1164
public loc_7b1182
public loc_7b1189
public loc_7b11cf
public loc_7b11d4
public loc_7b11dc
public loc_7b1204
public loc_7b1207
public loc_7b1224
public loc_7b1235
public loc_7b1240
public loc_7b124a
public loc_7b124c
.text segment byte public use32 'CODE'
sub_7b0d9c:
push ebp
mov ebp, esp
sub esp, 07Ch
push ebx
push esi
push edi
mov edi, dword ptr [ebp + 018h]
test edi, edi
mov esi, ecx
jne short loc_7b0db7
mov edi, dword ptr [esi + 098h]
mov dword ptr [ebp + 018h], edi
loc_7b0db7:
mov ebx, dword ptr [edi + 010h]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [ebx]
mov eax, dword ptr [edx + eax*4]
mov ecx, dword ptr [esi + 060h]
cmp ecx, dword ptr [eax]
jne near ptr loc_7b11cf
mov eax, dword ptr [esi + 098h]
mov ecx, dword ptr [eax]
mov eax, dword ptr [eax + 0Ch]
and dword ptr [ebp - 4], 0
mov dword ptr [ebp - 018h], ecx
and ecx, 0FFFFFFh
cmp ecx, eax
jne near ptr loc_7b11cf
and dword ptr [ebp - 0Ch], 0
test eax, eax
jbe near ptr loc_7b0ed5
mov ecx, dword ptr [esi + 090h]
mov eax, dword ptr [ebp + 010h]
shl ecx, 0Fh
sar ecx, 01Fh
sub eax, ebx
mov dword ptr [ebp - 8], ebx
mov dword ptr [ebp - 014h], eax
jmp short loc_7b0e15
loc_7b0e12:
mov eax, dword ptr [ebp - 014h]
loc_7b0e15:
test ecx, ecx
mov ebx, dword ptr [ebp - 8]
mov eax, dword ptr [eax + ebx*1]
mov eax, dword ptr [edx + eax*4]
mov ebx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [edx + ebx*4]
mov dword ptr [ebp - 010h], edx
je short loc_7b0e43
test byte ptr [eax + 021h], 2
je short loc_7b0e43
cmp dword ptr [ebp + 8], 080000h
jne short loc_7b0e43
mov dword ptr [ebp - 4], 1
loc_7b0e43:
mov eax, dword ptr [eax + 020h]
mov edx, 0F0000h
db 085h,0C2h ; test edx, eax
je short loc_7b0e6e
mov ebx, dword ptr [ebp + 0Ch]
not ebx
and ebx, eax
db 085h,0DAh ; test edx, ebx
je short loc_7b0e6e
cmp dword ptr [ebp + 8], 080000h
jne near ptr loc_7b11cf
mov dword ptr [ebp - 4], 1
loc_7b0e6e:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax]
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [edx + eax*4]
test byte ptr [eax + 021h], 0FEh
je short loc_7b0e94
cmp dword ptr [ebp + 8], 080000h
jne near ptr loc_7b11cf
xor ebx, ebx
inc ebx
mov dword ptr [ebp - 4], ebx
jmp short loc_7b0e97
loc_7b0e94:
xor ebx, ebx
inc ebx
loc_7b0e97:
mov eax, dword ptr [esi + 090h]
test al, 010h
je short loc_7b0ebc
mov eax, dword ptr [ebp - 010h]
test byte ptr [eax + 5], 1
je short loc_7b0ebc
mov eax, dword ptr [ebp - 018h]
and eax, 0FF000000h
cmp eax, 011000000h
jne short loc_7b0ef8
mov dword ptr [ebp - 4], ebx
loc_7b0ebc:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi + 098h]
mov ebx, dword ptr [ebp - 0Ch]
add dword ptr [ebp - 8], 4
cmp ebx, dword ptr [eax + 0Ch]
jb near ptr loc_7b0e12
loc_7b0ed5:
and dword ptr [ebp + 8], 0
cmp dword ptr [edi + 0Ch], 0
jbe near ptr loc_7b0fa0
mov eax, dword ptr [ebp + 014h]
mov ebx, dword ptr [ebp + 010h]
not eax
mov dword ptr [ebp + 0Ch], eax
lea eax, [ebp - 02Ch]
sub ebx, eax
mov dword ptr [ebp - 018h], ebx
jmp short loc_7b0f02
loc_7b0ef8:
mov eax, ebx
jmp near ptr loc_7b124c
loc_7b0eff:
mov ebx, dword ptr [ebp - 018h]
loc_7b0f02:
mov eax, dword ptr [edi + 010h]
mov ecx, dword ptr [ebp + 8]
mov edx, dword ptr [esi + 014h]
shl ecx, 2
cmp dword ptr [ebp - 4], 0
mov eax, dword ptr [ecx + eax*1]
mov eax, dword ptr [edx + eax*4]
lea edi, [ebp + ecx*1 - 02Ch]
mov ebx, dword ptr [edi + ebx*1]
mov edx, dword ptr [edx + ebx*4]
mov ebx, dword ptr [eax + 4]
mov dword ptr [edi], ebx
mov edi, dword ptr [eax + 8]
mov ebx, dword ptr [eax + 02Ch]
mov dword ptr [ebp + ecx*1 - 03Ch], edi
mov edi, dword ptr [eax + 0Ch]
mov dword ptr [ebp + ecx*1 - 04Ch], edi
mov edi, dword ptr [eax + 020h]
mov dword ptr [ebp + ecx*1 - 06Ch], ebx
mov ebx, dword ptr [eax + 04Ch]
mov dword ptr [ebp + ecx*1 - 05Ch], edi
mov dword ptr [ebp + ecx*1 - 07Ch], ebx
jne short loc_7b0f7f
mov ecx, dword ptr [edx]
mov dword ptr [eax], ecx
mov ecx, dword ptr [edx + 4]
mov dword ptr [eax + 4], ecx
mov ecx, dword ptr [edx + 8]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [edx + 0Ch]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [edx + 02Ch]
mov dword ptr [eax + 02Ch], ecx
mov ecx, dword ptr [edx + 04Ch]
mov dword ptr [eax + 04Ch], ecx
mov edx, dword ptr [edx + 020h]
mov ecx, edx
xor ecx, dword ptr [ebp + 014h]
and edx, dword ptr [ebp + 0Ch]
or ecx, edx
or ecx, edi
jmp short loc_7b0f8b
loc_7b0f7f:
mov edx, dword ptr [ebp + 0Ch]
mov ecx, edi
xor ecx, dword ptr [ebp + 014h]
and edx, edi
or ecx, edx
loc_7b0f8b:
inc dword ptr [ebp + 8]
mov edi, dword ptr [ebp + 018h]
mov dword ptr [eax + 020h], ecx
mov eax, dword ptr [ebp + 8]
cmp eax, dword ptr [edi + 0Ch]
jb near ptr loc_7b0eff
loc_7b0fa0:
xor ebx, ebx
cmp dword ptr [edi + 0Ch], ebx
jbe short loc_7b0fc3
loc_7b0fa7:
mov eax, dword ptr [edi + 010h]
push dword ptr [eax + ebx*4]
mov ecx, esi
call near ptr sub_7aea96
cmp eax, 1
je near ptr loc_7b1182
inc ebx
cmp ebx, dword ptr [edi + 0Ch]
jb short loc_7b0fa7
loc_7b0fc3:
mov edx, dword ptr [edi + 0Ch]
or dword ptr [ebp + 0Ch], 0FFFFFFFFh
and dword ptr [ebp + 018h], 0
or dword ptr [ebp + 8], 0FFFFFFFFh
test edx, edx
jbe near ptr loc_7b1082
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [edi + 010h]
lea ebx, [ebp - 02Ch]
sub ebx, eax
mov dword ptr [ebp - 014h], ebx
lea ebx, [ebp - 03Ch]
sub ebx, eax
mov dword ptr [ebp - 010h], ebx
sub ecx, eax
lea ebx, [ebp - 04Ch]
sub ebx, eax
mov dword ptr [ebp - 018h], ecx
mov dword ptr [ebp - 01Ch], ebx
mov dword ptr [ebp - 8], edx
jmp short loc_7b1005
loc_7b1002:
mov ecx, dword ptr [ebp - 018h]
loc_7b1005:
mov edx, dword ptr [ecx + eax*1]
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [ecx + edx*4]
mov ebx, dword ptr [eax]
mov ecx, dword ptr [ecx + ebx*4]
mov dword ptr [ebp - 0Ch], edx
mov edx, dword ptr [edx + 038h]
cmp edx, dword ptr [ebp + 0Ch]
jae short loc_7b1021
mov dword ptr [ebp + 0Ch], edx
loc_7b1021:
mov edx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edx + 03Ch]
cmp edx, dword ptr [ebp + 018h]
jbe short loc_7b102f
mov dword ptr [ebp + 018h], edx
loc_7b102f:
mov edx, dword ptr [esi + 060h]
cmp edx, dword ptr [ecx]
jne short loc_7b105a
mov edx, dword ptr [ebp - 014h]
mov edx, dword ptr [edx + eax*1]
cmp edx, dword ptr [ecx + 4]
jne short loc_7b105a
mov edx, dword ptr [ebp - 010h]
mov edx, dword ptr [edx + eax*1]
cmp edx, dword ptr [ecx + 8]
jne short loc_7b105a
mov edx, dword ptr [ebp - 01Ch]
mov edx, dword ptr [edx + eax*1]
cmp edx, dword ptr [ecx + 0Ch]
jne short loc_7b105a
mov ecx, dword ptr [ebp - 0Ch]
loc_7b105a:
mov ecx, dword ptr [ecx + 034h]
cmp ecx, dword ptr [ebp + 8]
jae short loc_7b1065
mov dword ptr [ebp + 8], ecx
loc_7b1065:
add eax, 4
dec dword ptr [ebp - 8]
jne short loc_7b1002
mov eax, dword ptr [ebp + 018h]
cmp dword ptr [ebp + 8], eax
jae short loc_7b1082
test byte ptr [esi + 093h], 4
je near ptr loc_7b1182
loc_7b1082:
cmp dword ptr [ebp - 4], 0
jne near ptr loc_7b1240
mov eax, dword ptr [ebp + 0Ch]
jmp near ptr loc_7b1164
loc_7b1094:
mov ecx, dword ptr [esi + 018h]
mov edx, dword ptr [ecx + eax*4]
mov ecx, dword ptr [edx]
test ecx, ecx
mov dword ptr [ebp - 8], edx
je near ptr loc_7b1160
mov eax, dword ptr [edx + 8]
mov ebx, dword ptr [edx + 4]
and dword ptr [ebp - 010h], 0
lea ebx, [eax + ebx*4]
and ecx, 0FFFFFFh
cmp eax, ebx
mov dword ptr [ebp - 4], ebx
jae near ptr loc_7b1160
loc_7b10c5:
and dword ptr [ebp + 0Ch], 0
and dword ptr [ebp + 8], 0
test ecx, ecx
jbe short loc_7b1140
loc_7b10d1:
and dword ptr [ebp - 0Ch], 0
cmp dword ptr [edi + 0Ch], 0
jbe short loc_7b1106
mov edx, dword ptr [edi + 010h]
jmp short loc_7b10e3
loc_7b10e0:
mov edx, dword ptr [ebp - 01Ch]
loc_7b10e3:
mov ebx, dword ptr [ebp + 8]
mov ebx, dword ptr [eax + ebx*4]
cmp dword ptr [edx], ebx
je short loc_7b1100
inc dword ptr [ebp - 0Ch]
add edx, 4
mov dword ptr [ebp - 01Ch], edx
mov edx, dword ptr [ebp - 0Ch]
cmp edx, dword ptr [edi + 0Ch]
jb short loc_7b10e0
jmp short loc_7b1103
loc_7b1100:
inc dword ptr [ebp + 0Ch]
loc_7b1103:
mov edx, dword ptr [ebp - 8]
loc_7b1106:
inc dword ptr [ebp + 8]
cmp dword ptr [ebp + 8], ecx
jb short loc_7b10d1
cmp dword ptr [ebp + 0Ch], 0
je short loc_7b1140
cmp dword ptr [ebp + 0Ch], ecx
jne short loc_7b1182
mov ebx, dword ptr [edx]
and ebx, 0FF000000h
cmp ebx, 0F7000000h
je short loc_7b1182
cmp ebx, 0F8000000h
je short loc_7b1182
cmp ebx, 0F9000000h
je short loc_7b1182
mov dword ptr [ebp - 010h], 1
loc_7b1140:
lea eax, [eax + ecx*4]
cmp eax, dword ptr [ebp - 4]
jb near ptr loc_7b10c5
cmp dword ptr [ebp - 010h], 0
je short loc_7b1160
mov eax, dword ptr [esi]
push 0
push edx
mov ecx, esi
call dword ptr [eax + 024h]
test eax, eax
jne short loc_7b1182
loc_7b1160:
mov eax, dword ptr [ebp - 014h]
inc eax
loc_7b1164:
cmp eax, dword ptr [ebp + 018h]
mov dword ptr [ebp - 014h], eax
jbe near ptr loc_7b1094
lea eax, [esi + 0F0h]
xor ecx, ecx
cmp dword ptr [eax], ecx
je short loc_7b11d4
mov dword ptr [eax], 2
loc_7b1182:
xor edx, edx
cmp dword ptr [edi + 0Ch], edx
jbe short loc_7b11cf
loc_7b1189:
mov ecx, dword ptr [edi + 010h]
mov ebx, dword ptr [esi + 014h]
mov eax, edx
shl eax, 2
mov ecx, dword ptr [eax + ecx*1]
mov ecx, dword ptr [ebx + ecx*4]
mov ebx, dword ptr [esi + 060h]
mov dword ptr [ecx], ebx
mov ebx, dword ptr [ebp + eax*1 - 02Ch]
mov dword ptr [ecx + 4], ebx
mov ebx, dword ptr [ebp + eax*1 - 03Ch]
mov dword ptr [ecx + 8], ebx
mov ebx, dword ptr [ebp + eax*1 - 04Ch]
mov dword ptr [ecx + 0Ch], ebx
mov ebx, dword ptr [ebp + eax*1 - 05Ch]
mov dword ptr [ecx + 020h], ebx
mov ebx, dword ptr [ebp + eax*1 - 06Ch]
mov eax, dword ptr [ebp + eax*1 - 07Ch]
inc edx
mov dword ptr [ecx + 02Ch], ebx
mov dword ptr [ecx + 04Ch], eax
cmp edx, dword ptr [edi + 0Ch]
jb short loc_7b1189
loc_7b11cf:
xor eax, eax
inc eax
jmp short loc_7b124c
loc_7b11d4:
cmp dword ptr [edi + 0Ch], ecx
mov dword ptr [ebp + 8], ecx
jbe short loc_7b1235
loc_7b11dc:
mov edx, dword ptr [ebp + 8]
mov ecx, dword ptr [edi + 010h]
mov ebx, dword ptr [ebp + 010h]
mov eax, dword ptr [esi + 014h]
shl edx, 2
mov ecx, dword ptr [edx + ecx*1]
mov edx, dword ptr [edx + ebx*1]
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [eax + edx*4]
mov ebx, dword ptr [eax + 024h]
cmp ebx, -1
jne short loc_7b1204
mov dword ptr [ecx + 024h], edx
jmp short loc_7b1207
loc_7b1204:
mov dword ptr [ecx + 024h], ebx
loc_7b1207:
cmp dword ptr [ebp + 014h], 080000h
mov edx, dword ptr [eax + 018h]
mov dword ptr [ecx + 018h], edx
jne short loc_7b1224
test dl, 4
je short loc_7b1224
imul edx, edx, -5
or edx, 8
mov dword ptr [ecx + 018h], edx
loc_7b1224:
push eax
call near ptr ?Instance@CArgument@D3DXShader@@QAEJPAV12@@Z
inc dword ptr [ebp + 8]
mov eax, dword ptr [ebp + 8]
cmp eax, dword ptr [edi + 0Ch]
jb short loc_7b11dc
loc_7b1235:
mov eax, dword ptr [esi + 098h]
and dword ptr [eax], 0
jmp short loc_7b124a
loc_7b1240:
mov esi, dword ptr [esi + 098h]
mov byte ptr [esi + 3], 010h
loc_7b124a:
xor eax, eax
loc_7b124c:
pop edi
pop esi
pop ebx
leave
ret 014h
.text ends
end
