.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalWarnin:byte
extern sub_785b11:near
extern sub_785f11:near
extern sub_789a10:near
extern sub_78a0c2:near
extern sub_78a332:near
extern sub_78a54c:near
extern sub_78a7ca:near
extern sub_78b343:near
extern sub_78c614:near
extern sub_78c910:near
extern sub_78cb70:near
extern sub_79099c:near
public sub_791e2c
public loc_791e40
public loc_791e5a
public loc_791f10
public loc_791f27
public loc_791f56
public loc_791f75
public loc_791f7b
public loc_791f7d
public loc_791f7f
.text segment byte public use32 'CODE'
sub_791e2c:
push ebp
mov ebp, esp
push ecx
push esi
mov esi, ecx
test byte ptr [esi + 034h], 8
je short loc_791e40
xor eax, eax
jmp near ptr loc_791f7f
loc_791e40:
mov ecx, esi
call near ptr sub_78a0c2
test eax, eax
jl near ptr loc_791f7f
and dword ptr [ebp - 4], 0
push ebx
push edi
mov ebx, 0100h
loc_791e5a:
mov ecx, esi
call near ptr sub_79099c
test eax, eax
jl near ptr loc_791f7d
xor ecx, ecx
test eax, eax
sete cl
mov edi, ecx
mov ecx, esi
call near ptr sub_785b11
test eax, eax
jl near ptr loc_791f7d
xor ecx, ecx
test eax, eax
sete cl
or edi, ecx
mov ecx, esi
call near ptr sub_78a332
test eax, eax
jl near ptr loc_791f7d
xor ecx, ecx
test eax, eax
sete cl
or edi, ecx
mov ecx, esi
call near ptr sub_78a54c
test eax, eax
jl near ptr loc_791f7d
xor ecx, ecx
test eax, eax
sete cl
or edi, ecx
mov ecx, esi
call near ptr sub_78a7ca
test eax, eax
jl near ptr loc_791f7d
xor ecx, ecx
test eax, eax
sete cl
or edi, ecx
mov ecx, esi
call near ptr sub_78b343
test eax, eax
jl near ptr loc_791f7d
xor ecx, ecx
test eax, eax
sete cl
or edi, ecx
mov ecx, esi
call near ptr sub_78c614
test eax, eax
jl near ptr loc_791f7d
xor ecx, ecx
test eax, eax
sete cl
or ecx, edi
je short loc_791f10
inc dword ptr [ebp - 4]
cmp dword ptr [ebp - 4], ebx
jb near ptr loc_791e5a
loc_791f10:
cmp dword ptr [ebp - 4], ebx
jne short loc_791f27
push offset aInternalWarnin
push 0
push 0
push esi
call near ptr sub_789a10
add esp, 010h
loc_791f27:
mov ecx, esi
mov dword ptr [esi + 03Ch], 1
call near ptr sub_78c910
test eax, eax
jl short loc_791f7d
mov ecx, esi
call near ptr sub_785f11
test eax, eax
jl short loc_791f7d
mov ecx, esi
call near ptr sub_78cb70
test eax, eax
jl short loc_791f7d
xor edx, edx
cmp dword ptr [esi + 8], edx
jbe short loc_791f7b
loc_791f56:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [eax]
mov edi, dword ptr [esi + 010h]
mov ecx, dword ptr [edi + ecx*4]
mov ecx, dword ptr [ecx + 4]
test cl, cl
jns short loc_791f75
test ch, 2
jne short loc_791f75
mov ecx, dword ptr [esi + 050h]
mov dword ptr [eax], ecx
loc_791f75:
inc edx
cmp edx, dword ptr [esi + 8]
jb short loc_791f56
loc_791f7b:
xor eax, eax
loc_791f7d:
pop edi
pop ebx
loc_791f7f:
pop esi
leave
ret
.text ends
end
