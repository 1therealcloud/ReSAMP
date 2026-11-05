.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5922c0
public loc_5922d5
public loc_59232f
public loc_592349
public loc_59239d
public loc_5923b7
public loc_592413
public loc_59242d
public loc_592483
public loc_59248e
.text segment byte public use32 'CODE'
sub_5922c0:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [esp + 024h]
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, ecx
lea eax, [esi + 1]
loc_5922d5:
test ebx, ebx
mov dword ptr [esp + 018h], eax
jle short loc_592349
mov ecx, dword ptr [edi + 014h]
movzx edx, byte ptr [ecx + 2]
lea eax, [ebx - 1]
cmp eax, edx
jge short loc_592349
movzx ecx, byte ptr [ecx + 3]
cmp esi, ecx
jge short loc_592349
test eax, eax
jl short loc_592349
test esi, esi
jl short loc_592349
mov edx, eax
imul edx, edx, 01Eh
add edx, esi
movzx ecx, byte ptr [edi + edx*1 + 068h]
cmp ecx, 5
jne short loc_592349
mov ecx, ebx
imul ecx, ecx, 01Eh
add ecx, esi
mov edx, dword ptr [ebp + ecx*4 - 078h]
test edx, edx
lea ecx, [ebp + ecx*4 - 078h]
jne short loc_592349
mov dword ptr [ecx], 1
mov ecx, dword ptr [esp + 01Ch]
cmp eax, dword ptr [ecx]
jge short loc_59232f
mov dword ptr [ecx], eax
loc_59232f:
mov edx, dword ptr [esp + 028h]
push ebp
push edx
mov edx, dword ptr [esp + 02Ch]
push edx
mov edx, dword ptr [esp + 02Ch]
push edx
push ecx
push esi
push eax
mov ecx, edi
call near ptr sub_5922c0
loc_592349:
cmp esi, 01Dh
jge short loc_5923b7
mov eax, dword ptr [edi + 014h]
movzx ecx, byte ptr [eax + 2]
cmp ebx, ecx
jge short loc_5923b7
movzx eax, byte ptr [eax + 3]
mov edx, dword ptr [esp + 018h]
cmp edx, eax
jge short loc_5923b7
test ebx, ebx
jl short loc_5923b7
test edx, edx
jl short loc_5923b7
mov eax, ebx
imul eax, eax, 01Eh
lea ecx, [edx + eax*1]
movzx ecx, byte ptr [ecx + edi*1 + 068h]
cmp ecx, 5
jne short loc_5923b7
add eax, esi
mov ecx, dword ptr [ebp + eax*4 + 4]
test ecx, ecx
lea eax, [ebp + eax*4 + 4]
jne short loc_5923b7
mov dword ptr [eax], 1
mov eax, dword ptr [esp + 028h]
cmp edx, dword ptr [eax]
jle short loc_59239d
mov dword ptr [eax], edx
loc_59239d:
mov ecx, dword ptr [esp + 020h]
push ebp
push eax
mov eax, dword ptr [esp + 02Ch]
push eax
mov eax, dword ptr [esp + 028h]
push ecx
push eax
push edx
push ebx
mov ecx, edi
call near ptr sub_5922c0
loc_5923b7:
cmp ebx, 01Dh
jge short loc_59242d
mov ecx, dword ptr [edi + 014h]
movzx edx, byte ptr [ecx + 2]
lea eax, [ebx + 1]
cmp eax, edx
jge short loc_59242d
movzx ecx, byte ptr [ecx + 3]
cmp esi, ecx
jge short loc_59242d
test eax, eax
jl short loc_59242d
test esi, esi
jl near ptr loc_59248e
mov edx, eax
imul edx, edx, 01Eh
add edx, esi
movzx ecx, byte ptr [edx + edi*1 + 068h]
cmp ecx, 5
jne short loc_59242d
lea ecx, [ebx + 1]
imul ecx, ecx, 01Eh
add ecx, esi
mov edx, dword ptr [ebp + ecx*4]
test edx, edx
lea ecx, [ebp + ecx*4]
jne short loc_59242d
mov dword ptr [ecx], 1
mov ecx, dword ptr [esp + 020h]
cmp eax, dword ptr [ecx]
jle short loc_592413
mov dword ptr [ecx], eax
loc_592413:
mov edx, dword ptr [esp + 028h]
push ebp
push edx
mov edx, dword ptr [esp + 02Ch]
push edx
push ecx
mov ecx, dword ptr [esp + 02Ch]
push ecx
push esi
push eax
mov ecx, edi
call near ptr sub_5922c0
loc_59242d:
test esi, esi
jle short loc_59248e
mov eax, dword ptr [edi + 014h]
movzx edx, byte ptr [eax + 2]
cmp ebx, edx
jge short loc_59248e
mov ecx, dword ptr [esp + 018h]
movzx eax, byte ptr [eax + 3]
add ecx, -2
cmp ecx, eax
jge short loc_59248e
test ebx, ebx
jl short loc_59248e
test ecx, ecx
jl short loc_59248e
mov eax, ebx
imul eax, eax, 01Eh
lea edx, [ecx + eax*1]
movzx edx, byte ptr [edx + edi*1 + 068h]
cmp edx, 5
jne short loc_59248e
add eax, esi
mov edx, dword ptr [ebp + eax*4 - 4]
test edx, edx
lea eax, [ebp + eax*4 - 4]
jne short loc_59248e
mov dword ptr [eax], 1
mov eax, dword ptr [esp + 024h]
cmp ecx, dword ptr [eax]
jge short loc_592483
mov dword ptr [eax], ecx
loc_592483:
mov eax, dword ptr [esp + 018h]
dec esi
dec eax
jmp near ptr loc_5922d5
loc_59248e:
pop edi
pop esi
pop ebp
pop ebx
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
