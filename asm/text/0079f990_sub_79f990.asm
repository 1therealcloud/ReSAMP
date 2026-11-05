.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aCannotPerfor_0:byte
extern aCannotPerformD:byte
extern sub_7899a1:near
public sub_79f990
public loc_79f9a9
public loc_79f9d1
public loc_79f9dd
public loc_79f9fd
public loc_79fa0f
public loc_79fa2d
public loc_79fa64
public loc_79fa66
public loc_79fa75
public loc_79facf
public loc_79fae4
public loc_79fafe
public loc_79fb14
public loc_79fb23
public loc_79fb25
public loc_79fb2c
public loc_79fb38
public loc_79fb42
.text segment byte public use32 'CODE'
sub_79f990:
push ebp
mov ebp, esp
sub esp, 01Ch
push ebx
xor edx, edx
mov ebx, ecx
cmp dword ptr [ebx + 0Ch], edx
push esi
push edi
mov dword ptr [ebp - 4], edx
jbe near ptr loc_79fb23
loc_79f9a9:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 4]
mov esi, dword ptr [eax + ecx*4]
cmp esi, edx
je near ptr loc_79fb14
cmp dword ptr [esi], edx
je near ptr loc_79fb14
cmp dword ptr [esi + 0Ch], edx
mov dword ptr [ebp - 018h], edx
mov dword ptr [ebp - 0Ch], edx
jbe near ptr loc_79fb14
loc_79f9d1:
cmp dword ptr [ebp + 0Ch], edx
mov dword ptr [ebp - 8], edx
jbe near ptr loc_79fa75
loc_79f9dd:
mov eax, dword ptr [ebp + 8]
mov ecx, dword ptr [ebp - 8]
mov edx, dword ptr [eax + ecx*4]
mov eax, dword ptr [ebx + 014h]
mov eax, dword ptr [eax + edx*4]
mov ecx, dword ptr [eax]
cmp ecx, dword ptr [ebx + 058h]
jne short loc_79f9fd
cmp byte ptr [eax + 050h], 3
jne near ptr loc_79fb2c
loc_79f9fd:
mov ecx, dword ptr [esi + 010h]
mov edi, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx + edi*4]
cmp ecx, edx
je short loc_79fa0f
cmp ecx, dword ptr [eax + 024h]
jne short loc_79fa64
loc_79fa0f:
mov edi, dword ptr [esi]
mov eax, dword ptr [esi + 4]
xor edx, edx
and edi, 0FFFFFFh
div edi
xor edx, edx
mov dword ptr [ebp - 014h], edx
cmp eax, edx
mov dword ptr [ebp - 01Ch], eax
jbe short loc_79fa66
mov dword ptr [ebp - 010h], edx
loc_79fa2d:
push dword ptr [ebp + 014h]
mov eax, dword ptr [esi + 8]
push dword ptr [ebp + 010h]
add eax, dword ptr [ebp - 010h]
push edi
push eax
mov ecx, ebx
call near ptr sub_79f990
test eax, eax
jl near ptr loc_79fb25
inc dword ptr [ebp - 014h]
mov eax, edi
shl eax, 2
add dword ptr [ebp - 010h], eax
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 018h], 1
jb short loc_79fa2d
loc_79fa64:
xor edx, edx
loc_79fa66:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [ebp + 0Ch]
jb near ptr loc_79f9dd
loc_79fa75:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_79f9d1
cmp dword ptr [ebp - 018h], edx
je near ptr loc_79fb14
mov eax, dword ptr [esi]
mov ecx, eax
and ecx, 0FF000000h
cmp ecx, 040000000h
je short loc_79facf
cmp ecx, 044000000h
je short loc_79facf
cmp ecx, 048000000h
je short loc_79facf
cmp ecx, 04C000000h
je short loc_79facf
cmp ecx, 0EE000000h
je short loc_79facf
cmp ecx, 0EF000000h
je short loc_79facf
cmp ecx, 034000000h
jne short loc_79fafe
loc_79facf:
and eax, 0FFFFFFh
lea ecx, [eax + eax*1]
cmp eax, ecx
mov dword ptr [ebp - 01Ch], ecx
jae short loc_79fafe
mov ecx, dword ptr [esi + 8]
lea ecx, [ecx + eax*4]
loc_79fae4:
mov edx, dword ptr [ebx + 014h]
mov edi, dword ptr [ecx]
mov edi, dword ptr [edx + edi*4]
mov edx, dword ptr [ebx + 060h]
cmp dword ptr [edi], edx
je short loc_79fb38
inc eax
add ecx, 4
cmp eax, dword ptr [ebp - 01Ch]
jb short loc_79fae4
xor edx, edx
loc_79fafe:
mov eax, dword ptr [ebp + 014h]
mov ecx, dword ptr [eax]
mov edi, dword ptr [ebp + 010h]
mov dword ptr [edi + ecx*4], esi
mov ecx, dword ptr [ebx + 018h]
mov esi, dword ptr [ebp - 4]
mov dword ptr [ecx + esi*4], edx
inc dword ptr [eax]
loc_79fb14:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_79f9a9
loc_79fb23:
xor eax, eax
loc_79fb25:
pop edi
pop esi
pop ebx
leave
ret 010h
loc_79fb2c:
push offset aCannotPerformD
push 011A1h
jmp short loc_79fb42
loc_79fb38:
push offset aCannotPerfor_0
push 011B6h
loc_79fb42:
push dword ptr [esi + 034h]
push ebx
call near ptr sub_7899a1
add esp, 010h
mov eax, 080004005h
jmp short loc_79fb25
.text ends
end
