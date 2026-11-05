.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern a_biasOpportuni:byte
extern sub_789a10:near
extern sub_7af123:near
extern sub_7b0d9c:near
extern unk_859058:byte
public sub_7b15ce
public loc_7b15f7
public loc_7b162e
public loc_7b164c
public loc_7b1669
public loc_7b166c
public loc_7b16aa
public loc_7b16b5
public loc_7b1704
public loc_7b170b
public loc_7b1757
public loc_7b1779
public loc_7b178b
public loc_7b17a6
public loc_7b17c8
public loc_7b17d6
public loc_7b17e6
public loc_7b17e9
public loc_7b17fa
public loc_7b1890
public loc_7b189d
public loc_7b18a4
public loc_7b18a7
public loc_7b18a9
.text segment byte public use32 'CODE'
sub_7b15ce:
push ebp
mov ebp, esp
sub esp, 024h
push edi
mov edi, ecx
mov ecx, dword ptr [edi + 098h]
mov eax, dword ptr [ecx]
mov edx, eax
and edx, 0FF000000h
cmp edx, 024000000h
je short loc_7b15f7
xor eax, eax
inc eax
jmp near ptr loc_7b18a9
loc_7b15f7:
and eax, 0FFFFFFh
mov edx, eax
mov eax, dword ptr [ecx + 8]
mov ecx, edx
shl ecx, 2
push ebx
mov ebx, dword ptr [edi + 010h]
mov dword ptr [ebp - 8], edx
add ecx, eax
mov edx, dword ptr [ecx]
push esi
mov esi, dword ptr [edi + 014h]
mov edx, dword ptr [esi + edx*4]
mov edx, dword ptr [edx]
mov edx, dword ptr [ebx + edx*4]
test byte ptr [edx + 4], 080h
je short loc_7b162e
and dword ptr [ebp - 0Ch], 0
mov dword ptr [ebp - 4], eax
mov eax, ecx
jmp short loc_7b164c
loc_7b162e:
mov edx, dword ptr [eax]
mov edx, dword ptr [esi + edx*4]
mov edx, dword ptr [edx]
mov edx, dword ptr [ebx + edx*4]
test byte ptr [edx + 4], 080h
je near ptr loc_7b18a4
mov dword ptr [ebp - 0Ch], 1
mov dword ptr [ebp - 4], ecx
loc_7b164c:
xor edx, edx
cmp dword ptr [ebp - 8], edx
mov dword ptr [edi + 0F0h], edx
mov dword ptr [ebp - 010h], edx
jbe short loc_7b16b5
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 010h]
sub eax, edx
mov dword ptr [ebp - 014h], eax
jmp short loc_7b166c
loc_7b1669:
mov eax, dword ptr [ebp - 014h]
loc_7b166c:
mov eax, dword ptr [eax + edx*1]
mov eax, dword ptr [esi + eax*4]
fld qword ptr [eax + 010h]
fcomp qword ptr ds:[unk_859058]
fnstsw ax
test ah, 044h
jp near ptr loc_7b18a4
mov eax, dword ptr [edx]
mov eax, dword ptr [esi + eax*4]
test byte ptr [eax + 021h], 2
jne short loc_7b16aa
test byte ptr [eax + 018h], 4
jne short loc_7b16aa
test byte ptr [edi + 092h], 2
je short loc_7b16aa
mov dword ptr [edi + 0F0h], 1
loc_7b16aa:
inc ecx
add edx, 4
cmp ecx, dword ptr [ebp - 8]
jb short loc_7b1669
xor edx, edx
loc_7b16b5:
mov ecx, dword ptr [edi + 098h]
mov eax, dword ptr [ecx + 010h]
mov eax, dword ptr [eax]
mov eax, dword ptr [esi + eax*4]
mov eax, dword ptr [eax]
cmp eax, dword ptr [edi + 060h]
jne short loc_7b170b
push edx
mov eax, 020000h
push eax
push dword ptr [ebp - 4]
mov ecx, edi
push edx
push eax
call near ptr sub_7b0d9c
cmp dword ptr [edi + 0F0h], 2
mov esi, eax
jne short loc_7b1704
mov eax, dword ptr [edi + 098h]
push offset a_biasOpportuni
push 0125Dh
push dword ptr [eax + 034h]
push edi
call near ptr sub_789a10
add esp, 010h
loc_7b1704:
mov eax, esi
jmp near ptr loc_7b18a7
loc_7b170b:
cmp eax, dword ptr [edi + 05Ch]
jne near ptr loc_7b18a4
push 2
lea eax, [ebp - 020h]
push eax
mov eax, dword ptr [ebp - 8]
and eax, 0FFFFFFh
push ecx
or eax, 024000000h
push eax
mov ecx, edi
call near ptr sub_7af123
test eax, eax
jne near ptr loc_7b18a7
mov eax, dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp + eax*4 - 020h]
test eax, eax
mov dword ptr [ebp - 0Ch], eax
je near ptr loc_7b18a4
and dword ptr [ebp - 4], 0
cmp dword ptr [ebp - 8], 0
jbe short loc_7b178b
mov ecx, dword ptr [eax + 8]
loc_7b1757:
mov eax, dword ptr [ecx]
mov eax, dword ptr [esi + eax*4]
test byte ptr [eax + 022h], 0Fh
jne short loc_7b178b
mov edx, dword ptr [eax]
mov edx, dword ptr [ebx + edx*4]
test byte ptr [edx + 5], 1
jne short loc_7b178b
test byte ptr [eax + 021h], 2
jne short loc_7b1779
test byte ptr [eax + 018h], 4
je short loc_7b178b
loc_7b1779:
and dword ptr [ebp - 014h], 0
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add ecx, 4
cmp eax, dword ptr [ebp - 8]
jb short loc_7b1757
loc_7b178b:
mov eax, dword ptr [ebp - 8]
cmp dword ptr [ebp - 4], eax
je short loc_7b17e6
and dword ptr [ebp - 4], 0
test eax, eax
jbe short loc_7b17d6
mov ecx, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [ecx + 8]
shl eax, 2
add ecx, eax
loc_7b17a6:
mov eax, dword ptr [ecx]
mov eax, dword ptr [esi + eax*4]
test byte ptr [eax + 022h], 0Fh
jne short loc_7b17d6
mov edx, dword ptr [eax]
mov edx, dword ptr [ebx + edx*4]
test byte ptr [edx + 5], 1
jne short loc_7b17d6
test byte ptr [eax + 021h], 2
jne short loc_7b17c8
test byte ptr [eax + 018h], 4
je short loc_7b17d6
loc_7b17c8:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add ecx, 4
cmp eax, dword ptr [ebp - 8]
jb short loc_7b17a6
loc_7b17d6:
mov eax, dword ptr [ebp - 8]
cmp dword ptr [ebp - 4], eax
je near ptr loc_7b18a4
mov ecx, eax
jmp short loc_7b17e9
loc_7b17e6:
mov ecx, dword ptr [ebp - 014h]
loc_7b17e9:
and dword ptr [ebp - 4], 0
test eax, eax
jbe near ptr loc_7b1890
mov ebx, ecx
shl ebx, 2
loc_7b17fa:
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [edi + 014h]
mov eax, dword ptr [eax + 8]
mov eax, dword ptr [ebx + eax*1]
mov esi, dword ptr [ecx + eax*4]
fld qword ptr [esi + 010h]
push ecx
push ecx
fstp qword ptr [esp]
push dword ptr [esi + 0Ch]
mov ecx, edi
push dword ptr [esi + 8]
push dword ptr [esi]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
cmp eax, -1
mov ecx, dword ptr [ebp - 4]
mov dword ptr [ebp + ecx*4 - 024h], eax
je short loc_7b189d
mov ecx, dword ptr [edi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [edx + 8]
mov edx, dword ptr [ebx + edx*1]
mov dword ptr [ecx + 024h], edx
mov edx, dword ptr [esi + 02Ch]
mov dword ptr [ecx + 02Ch], edx
mov edx, dword ptr [esi + 034h]
mov dword ptr [ecx + 034h], edx
mov edx, dword ptr [esi + 038h]
mov dword ptr [ecx + 038h], edx
mov edx, dword ptr [esi + 038h]
mov dword ptr [ecx + 03Ch], edx
mov edx, dword ptr [esi + 020h]
or edx, 020000h
mov dword ptr [ecx + 020h], edx
mov ecx, dword ptr [ebp - 0Ch]
mov edx, dword ptr [ecx + 8]
mov dword ptr [ebx + edx*1], eax
mov eax, dword ptr [edi + 098h]
mov edx, dword ptr [eax + 010h]
mov eax, dword ptr [ebp - 4]
mov edx, dword ptr [edx + eax*4]
mov ecx, dword ptr [ecx + 010h]
mov dword ptr [ecx + eax*4], edx
inc eax
add ebx, 4
cmp eax, dword ptr [ebp - 8]
mov dword ptr [ebp - 4], eax
jb near ptr loc_7b17fa
loc_7b1890:
mov eax, dword ptr [edi + 098h]
and dword ptr [eax], 0
xor eax, eax
jmp short loc_7b18a7
loc_7b189d:
mov eax, 08007000Eh
jmp short loc_7b18a7
loc_7b18a4:
xor eax, eax
inc eax
loc_7b18a7:
pop esi
pop ebx
loc_7b18a9:
pop edi
leave
ret
.text ends
end
