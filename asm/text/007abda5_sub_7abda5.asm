.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern aTooManyArgumen:byte
extern aTooManyOutputs:byte
extern sub_7899a1:near
extern sub_79092d:near
extern sub_7aba8f:near
extern sub_7abaf3:near
extern sub_7abb88:near
extern sub_7b25ab:near
extern sub_7b25d6:near
public sub_7abda5
public loc_7abddd
public loc_7abdf4
public loc_7abe05
public loc_7abe0d
public loc_7abe2b
public loc_7abe51
public loc_7abe76
public loc_7abea4
public loc_7abeb0
public loc_7abebf
public loc_7abec5
public loc_7abf4a
public loc_7abf6c
public loc_7abfc0
public loc_7ac030
public loc_7ac081
public loc_7ac0e0
public loc_7ac0f4
public loc_7ac145
public loc_7ac1a4
public loc_7ac1b6
public loc_7ac267
public loc_7ac269
public loc_7ac27b
public loc_7ac280
public loc_7ac292
.text segment byte public use32 'CODE'
sub_7abda5:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
push esi
push edi
push dword ptr [ebp + 0Ch]
xor edi, edi
push dword ptr [ebp + 8]
mov esi, ecx
mov dword ptr [ebp - 8], edi
call near ptr sub_79092d
mov ebx, eax
cmp ebx, edi
jl near ptr loc_7ac269
mov eax, dword ptr [esi + 8]
cmp eax, edi
mov dword ptr [ebp + 0Ch], edi
mov dword ptr [ebp - 0Ch], edi
jbe short loc_7abe0d
mov edi, dword ptr [esi + 014h]
mov dword ptr [ebp - 014h], eax
loc_7abddd:
mov eax, dword ptr [edi]
mov edx, dword ptr [eax]
cmp dword ptr [esi + 050h], edx
jne short loc_7abdf4
mov ecx, dword ptr [eax + 8]
inc ecx
cmp ecx, dword ptr [ebp + 0Ch]
jbe short loc_7abdf4
mov dword ptr [ebp + 0Ch], ecx
jmp short loc_7abe05
loc_7abdf4:
cmp dword ptr [esi + 060h], edx
jne short loc_7abe05
mov eax, dword ptr [eax + 8]
inc eax
cmp eax, dword ptr [ebp - 0Ch]
jbe short loc_7abe05
mov dword ptr [ebp - 0Ch], eax
loc_7abe05:
add edi, 4
dec dword ptr [ebp - 014h]
jne short loc_7abddd
loc_7abe0d:
mov edi, dword ptr [ebp + 0Ch]
shl edi, 5
push edi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 8], eax
jne short loc_7abe2b
mov ebx, 08007000Eh
jmp near ptr loc_7ac269
loc_7abe2b:
cmp dword ptr [ebp - 0Ch], 040h
ja near ptr loc_7ac269
mov ecx, edi
mov edi, dword ptr [ebp - 8]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
xor edi, edi
cmp dword ptr [esi + 8], edi
jbe short loc_7abec5
loc_7abe51:
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [esi + 050h]
cmp ecx, dword ptr [eax]
jne short loc_7abe76
cmp dword ptr [eax + 4], -1
jne short loc_7abe76
mov edx, dword ptr [eax + 0Ch]
fld qword ptr [eax + 010h]
mov ecx, dword ptr [eax + 8]
lea ecx, [edx + ecx*4]
mov edx, dword ptr [ebp - 8]
fstp qword ptr [edx + ecx*8]
loc_7abe76:
cmp dword ptr [esi + 030h], 054580100h
jne short loc_7abebf
mov ecx, dword ptr [eax]
cmp dword ptr [esi + 058h], ecx
jne short loc_7abeb0
cmp dword ptr [eax + 8], 1
ja near ptr loc_7ac27b
mov edx, dword ptr [eax + 050h]
and edx, 0FFh
cmp edx, 2
jne short loc_7abea4
and dword ptr [eax + 8], 0
jmp short loc_7abeb0
loc_7abea4:
cmp edx, 3
jne short loc_7abeb0
mov dword ptr [eax + 8], 1
loc_7abeb0:
cmp dword ptr [esi + 05Ch], ecx
jne short loc_7abebf
cmp dword ptr [eax + 8], 0
ja near ptr loc_7ac292
loc_7abebf:
inc edi
cmp edi, dword ptr [esi + 8]
jb short loc_7abe51
loc_7abec5:
push dword ptr [esi + 030h]
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov ecx, esi
call near ptr sub_7b25d6
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov edi, dword ptr [ebp + 0Ch]
mov eax, edi
shl eax, 013h
add eax, 020000h
and eax, 07FFF0000h
or eax, 0FFFEh
push eax
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
push 054494C43h
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, edi
shl eax, 2
push eax
mov ecx, esi
mov dword ptr [ebp + 0Ch], eax
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
xor edi, edi
cmp dword ptr [ebp + 0Ch], edi
jbe short loc_7abf6c
loc_7abf4a:
mov eax, dword ptr [ebp - 8]
fld qword ptr [eax + edi*8]
push ecx
push ecx
mov ecx, esi
fstp qword ptr [esp]
call near ptr sub_7abb88
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
inc edi
cmp edi, dword ptr [ebp + 0Ch]
jb short loc_7abf4a
loc_7abf6c:
mov eax, dword ptr [esi + 0A4h]
push 0
mov ecx, esi
mov dword ptr [ebp - 0Ch], eax
call near ptr sub_7b25ab
mov ebx, eax
xor edi, edi
cmp ebx, edi
jl near ptr loc_7ac269
push 0434C5846h
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
cmp ebx, edi
jl near ptr loc_7ac269
push dword ptr [esi + 0Ch]
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
cmp ebx, edi
jl near ptr loc_7ac269
cmp dword ptr [esi + 0Ch], edi
mov dword ptr [ebp - 014h], edi
jbe near ptr loc_7ac1b6
loc_7abfc0:
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [edi + eax*1]
push dword ptr [eax]
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [edi + eax*1]
push dword ptr [eax + 4]
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, dword ptr [esi + 018h]
mov eax, dword ptr [edi + eax*1]
push dword ptr [eax + 0Ch]
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, dword ptr [esi + 0A0h]
mov ecx, dword ptr [ebp - 0Ch]
and dword ptr [ebp + 0Ch], 0
lea eax, [eax + ecx*4]
add dword ptr [eax], 3
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [edi + eax*1]
cmp dword ptr [ecx + 4], 0
jbe near ptr loc_7ac0e0
loc_7ac030:
mov eax, dword ptr [edi + eax*1]
mov eax, dword ptr [eax + 8]
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [esi + 0A4h]
push 0
mov ecx, esi
mov dword ptr [ebp - 4], eax
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + 4]
cmp eax, -1
je short loc_7ac081
push dword ptr [ebp - 4]
mov ecx, esi
push eax
call near ptr sub_7aba8f
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
loc_7ac081:
push dword ptr [ebp - 010h]
mov ecx, esi
call near ptr sub_7abaf3
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
lea eax, [eax + ecx*4]
push eax
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, dword ptr [esi + 0A0h]
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 4]
lea ecx, [eax + ecx*4]
mov eax, dword ptr [eax + edx*4]
lea eax, [eax + eax*1 + 3]
add dword ptr [ecx], eax
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [edi + eax*1]
mov edx, dword ptr [ebp + 0Ch]
cmp edx, dword ptr [ecx + 4]
jb near ptr loc_7ac030
loc_7ac0e0:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [edi + eax*1]
and dword ptr [ebp + 0Ch], 0
cmp dword ptr [ecx + 0Ch], 0
jbe near ptr loc_7ac1a4
loc_7ac0f4:
mov eax, dword ptr [edi + eax*1]
mov eax, dword ptr [eax + 010h]
mov ecx, dword ptr [ebp + 0Ch]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
mov dword ptr [ebp - 010h], eax
mov eax, dword ptr [esi + 0A4h]
push 0
mov ecx, esi
mov dword ptr [ebp - 4], eax
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + 4]
cmp eax, -1
je short loc_7ac145
push dword ptr [ebp - 4]
mov ecx, esi
push eax
call near ptr sub_7aba8f
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
loc_7ac145:
push dword ptr [ebp - 010h]
mov ecx, esi
call near ptr sub_7abaf3
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
lea eax, [eax + ecx*4]
push eax
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, dword ptr [esi + 0A0h]
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ebp - 4]
lea ecx, [eax + ecx*4]
mov eax, dword ptr [eax + edx*4]
lea eax, [eax + eax*1 + 3]
add dword ptr [ecx], eax
inc dword ptr [ebp + 0Ch]
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [edi + eax*1]
mov edx, dword ptr [ebp + 0Ch]
cmp edx, dword ptr [ecx + 0Ch]
jb near ptr loc_7ac0f4
loc_7ac1a4:
inc dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 014h]
add edi, 4
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_7abfc0
loc_7ac1b6:
push 0F0F0F0F0h
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
push 0F0F0F0Fh
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl near ptr loc_7ac269
mov eax, dword ptr [esi + 0A0h]
mov ecx, dword ptr [ebp - 0Ch]
lea eax, [eax + ecx*4]
mov ecx, dword ptr [eax]
add ecx, 4
shl ecx, 010h
and ecx, 07FFF0000h
or ecx, 0FFFEh
mov dword ptr [eax], ecx
push 0FFFFh
mov ecx, esi
call near ptr sub_7b25ab
mov ebx, eax
test ebx, ebx
jl short loc_7ac269
cmp dword ptr [ebp + 8], 0
je short loc_7ac267
lea eax, [ebp + 0Ch]
push eax
mov eax, dword ptr [esi + 0A4h]
shl eax, 2
push eax
call near ptr ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z
mov ebx, eax
test ebx, ebx
jl short loc_7ac269
mov eax, dword ptr [ebp + 0Ch]
mov ebx, dword ptr [esi + 0A4h]
mov ecx, dword ptr [eax]
mov esi, dword ptr [esi + 0A0h]
push eax
shl ebx, 2
call dword ptr [ecx + 0Ch]
mov edi, eax
mov ecx, ebx
mov eax, ecx
shr ecx, 2
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 8]
mov dword ptr [ecx], eax
loc_7ac267:
xor ebx, ebx
loc_7ac269:
push dword ptr [ebp - 8]
call near ptr _ZdlPv
pop ecx
pop edi
pop esi
mov eax, ebx
pop ebx
leave
ret 8
loc_7ac27b:
push offset aTooManyArgumen
loc_7ac280:
push 01194h
push 0
push esi
call near ptr sub_7899a1
add esp, 010h
jmp short loc_7ac269
loc_7ac292:
push offset aTooManyOutputs
jmp short loc_7ac280
.text ends
end
