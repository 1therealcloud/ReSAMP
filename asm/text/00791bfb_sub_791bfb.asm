.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsMOV@CInstruction@D3DXShader@@QAEHXZ:near
extern sub_785f11:near
extern sub_789180:near
extern sub_7898e8:near
extern sub_789901:near
extern sub_78cb70:near
extern sub_7902d8:near
public sub_791bfb
public loc_791c92
public loc_791cb3
public loc_791d14
public loc_791d34
public loc_791d59
public loc_791da0
public loc_791dbc
public loc_791dca
public loc_791df1
public loc_791e25
public loc_791e27
public loc_791e29
.text segment byte public use32 'CODE'
sub_791bfb:
push ebp
mov ebp, esp
sub esp, 018h
push esi
push 0200h
mov esi, ecx
push 3
push dword ptr [esi + 060h]
call near ptr sub_789180
test eax, eax
jl near ptr loc_791e29
push 0201h
push 6
push dword ptr [esi + 064h]
mov ecx, esi
call near ptr sub_789180
test eax, eax
jl near ptr loc_791e29
push 1
push dword ptr [esi + 070h]
mov ecx, esi
push dword ptr [esi + 060h]
call near ptr sub_7902d8
test eax, eax
jl near ptr loc_791e29
push 1
push dword ptr [esi + 074h]
mov ecx, esi
push dword ptr [esi + 064h]
call near ptr sub_7902d8
test eax, eax
jl near ptr loc_791e29
mov eax, dword ptr [esi + 030h]
push ebx
mov ebx, 0FFFF0000h
and eax, ebx
cmp eax, 046580000h
push edi
mov edi, 0100h
jne short loc_791c92
push 0C0h
push edi
push dword ptr [esi + 054h]
mov ecx, esi
call near ptr sub_789180
test eax, eax
jl near ptr loc_791e27
loc_791c92:
mov eax, dword ptr [esi + 030h]
and eax, ebx
cmp eax, 0FFFE0000h
je short loc_791cb3
push edi
push 8
push dword ptr [esi + 058h]
mov ecx, esi
call near ptr sub_789180
test eax, eax
jl near ptr loc_791e27
loc_791cb3:
push 0
push 010h
push dword ptr [esi + 05Ch]
mov ecx, esi
call near ptr sub_789180
xor edi, edi
cmp eax, edi
jl near ptr loc_791e27
push edi
push 3
push dword ptr [esi + 060h]
mov ecx, esi
call near ptr sub_789180
cmp eax, edi
jl near ptr loc_791e27
push 1
push 6
push dword ptr [esi + 064h]
mov ecx, esi
call near ptr sub_789180
cmp eax, edi
jl near ptr loc_791e27
mov eax, dword ptr [esi + 030h]
and eax, ebx
cmp eax, ebx
je short loc_791d14
push edi
push 040h
push dword ptr [esi + 068h]
mov ecx, esi
call near ptr sub_789180
cmp eax, edi
jl near ptr loc_791e27
loc_791d14:
test byte ptr [esi + 034h], 8
jne near ptr loc_791e25
mov ecx, esi
mov dword ptr [ebp - 010h], edi
call near ptr sub_7898e8
cmp dword ptr [esi + 0Ch], edi
mov dword ptr [ebp - 8], edi
jbe near ptr loc_791e25
loc_791d34:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [ebp - 8]
mov edi, dword ptr [eax + ecx*4]
mov ecx, edi
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_791df1
xor ecx, ecx
cmp ecx, dword ptr [edi + 0Ch]
mov dword ptr [ebp - 0Ch], ecx
mov dword ptr [ebp - 4], ecx
jae short loc_791dca
loc_791d59:
mov edx, dword ptr [ebp - 4]
mov eax, dword ptr [edi + 010h]
mov ebx, dword ptr [edi + 8]
shl edx, 2
mov ecx, dword ptr [eax + edx*1]
mov eax, dword ptr [esi + 014h]
mov dword ptr [ebp - 018h], edx
mov edx, dword ptr [edx + ebx*1]
mov dword ptr [ebp - 014h], ecx
mov ecx, dword ptr [eax + ecx*4]
mov eax, dword ptr [eax + edx*4]
mov ebx, dword ptr [ecx]
cmp ebx, dword ptr [eax]
jne short loc_791da0
mov ebx, dword ptr [ecx + 4]
cmp ebx, dword ptr [eax + 4]
jne short loc_791da0
mov ebx, dword ptr [ecx + 8]
cmp ebx, dword ptr [eax + 8]
jne short loc_791da0
mov ebx, dword ptr [ecx + 0Ch]
cmp ebx, dword ptr [eax + 0Ch]
jne short loc_791da0
mov dword ptr [ecx + 01Ch], edx
mov ecx, dword ptr [ebp - 0Ch]
jmp short loc_791dbc
loc_791da0:
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [edi + 010h]
mov edx, dword ptr [ebp - 014h]
mov dword ptr [eax + ecx*4], edx
mov eax, dword ptr [edi + 8]
mov edx, dword ptr [ebp - 018h]
mov edx, dword ptr [eax + edx*1]
mov dword ptr [eax + ecx*4], edx
inc ecx
mov dword ptr [ebp - 0Ch], ecx
loc_791dbc:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [edi + 0Ch]
jb short loc_791d59
cmp ecx, dword ptr [edi + 0Ch]
loc_791dca:
je short loc_791df1
mov edx, ecx
and edx, 0FFFFFFh
mov eax, ecx
or edx, 010000000h
neg eax
sbb eax, eax
and eax, edx
mov dword ptr [edi], eax
mov dword ptr [edi + 4], ecx
mov dword ptr [edi + 0Ch], ecx
mov dword ptr [ebp - 010h], 1
loc_791df1:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_791d34
cmp dword ptr [ebp - 010h], 0
je short loc_791e25
mov ecx, esi
call near ptr sub_789901
test eax, eax
jl short loc_791e27
call near ptr sub_78cb70
test eax, eax
jl short loc_791e27
mov ecx, esi
call near ptr sub_785f11
test eax, eax
jl short loc_791e27
loc_791e25:
xor eax, eax
loc_791e27:
pop edi
pop ebx
loc_791e29:
pop esi
leave
ret
.text ends
end
