.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?IsMOV@CInstruction@D3DXShader@@QAEHXZ:near
extern ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ:near
extern sub_78937f:near
extern sub_7898e8:near
extern sub_789901:near
public sub_78c910
public loc_78c92d
public loc_78c94c
public loc_78c972
public loc_78c9d4
public loc_78c9f7
public loc_78ca43
public loc_78ca49
public loc_78ca50
public loc_78ca53
public loc_78ca62
public loc_78ca72
public loc_78ca7a
public loc_78cad2
public loc_78cad8
public loc_78cae8
public loc_78caf7
public loc_78cb00
public loc_78cb18
public loc_78cb1e
public loc_78cb48
public loc_78cb5e
public loc_78cb63
public loc_78cb6c
public loc_78cb6d
.text segment byte public use32 'CODE'
sub_78c910:
push ebp
mov ebp, esp
sub esp, 020h
push ebx
mov ebx, ecx
test byte ptr [ebx + 090h], 1
mov dword ptr [ebp - 010h], ebx
je short loc_78c92d
xor eax, eax
inc eax
jmp near ptr loc_78cb6d
loc_78c92d:
push esi
xor esi, esi
mov ecx, ebx
mov dword ptr [ebp - 01Ch], esi
call near ptr sub_7898e8
call near ptr sub_78937f
cmp dword ptr [ebx + 0Ch], esi
mov dword ptr [ebp - 014h], esi
jbe near ptr loc_78cb5e
push edi
loc_78c94c:
mov eax, dword ptr [ebx + 018h]
mov ecx, dword ptr [ebp - 014h]
mov esi, dword ptr [eax + ecx*4]
mov ecx, esi
call near ptr ?IsMOV@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je near ptr loc_78cb48
and dword ptr [ebp - 8], 0
cmp dword ptr [esi + 0Ch], 0
jbe near ptr loc_78caf7
loc_78c972:
mov edx, dword ptr [ebp - 8]
mov eax, dword ptr [esi + 010h]
shl edx, 2
mov ecx, dword ptr [edx + eax*1]
cmp ecx, -1
je near ptr loc_78cae8
mov eax, dword ptr [ebx + 014h]
mov edi, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 010h]
mov dword ptr [ebp - 020h], edi
mov edi, dword ptr [edi]
mov edi, dword ptr [ecx + edi*4]
test byte ptr [edi + 4], 010h
je near ptr loc_78cae8
mov edi, dword ptr [esi + 8]
mov edx, dword ptr [edx + edi*1]
mov eax, dword ptr [eax + edx*4]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx + edx*4]
test byte ptr [ecx + 4], 2
je near ptr loc_78cae8
mov eax, dword ptr [eax + 02Ch]
mov ecx, dword ptr [ebx + 018h]
mov edi, dword ptr [ecx + eax*4]
xor eax, eax
cmp dword ptr [edi + 0Ch], eax
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 4], eax
jbe near ptr loc_78ca62
loc_78c9d4:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [edi + 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
cmp dword ptr [eax + 4], -1
jne short loc_78ca53
cmp dword ptr [eax + 040h], 1
ja short loc_78ca53
mov eax, dword ptr [ebp - 8]
mov dword ptr [ebp - 0Ch], eax
jmp short loc_78ca49
loc_78c9f7:
mov edx, dword ptr [ebp - 4]
mov ecx, dword ptr [edi + 010h]
mov ecx, dword ptr [ecx + edx*4]
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [ebp - 0Ch]
cmp ecx, dword ptr [eax + edx*4]
jne short loc_78ca43
mov eax, dword ptr [esi + 010h]
mov ecx, edx
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ebp - 020h]
cmp edx, dword ptr [ecx]
jne short loc_78ca43
mov edx, dword ptr [eax + 8]
cmp edx, dword ptr [ecx + 8]
jne short loc_78ca43
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [eax + 0Ch]
je short loc_78ca50
cmp dword ptr [edi + 0Ch], 1
jbe short loc_78ca50
mov ecx, edi
call near ptr ?IsSpecial@CInstruction@D3DXShader@@QAEHXZ
test eax, eax
je short loc_78ca50
loc_78ca43:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
loc_78ca49:
cmp eax, dword ptr [esi + 0Ch]
jb short loc_78c9f7
jmp short loc_78ca53
loc_78ca50:
inc dword ptr [ebp - 018h]
loc_78ca53:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [edi + 0Ch]
jb near ptr loc_78c9d4
loc_78ca62:
mov eax, dword ptr [edi + 0Ch]
cmp dword ptr [ebp - 018h], eax
jb short loc_78cae8
and dword ptr [ebp - 4], 0
test eax, eax
jbe short loc_78cae8
loc_78ca72:
mov eax, dword ptr [ebp - 8]
mov dword ptr [ebp - 0Ch], eax
jmp short loc_78cad8
loc_78ca7a:
mov eax, dword ptr [ebp - 0Ch]
mov ecx, dword ptr [esi + 8]
mov ebx, dword ptr [ebp - 4]
mov edx, dword ptr [edi + 010h]
shl eax, 2
mov ecx, dword ptr [eax + ecx*1]
cmp dword ptr [edx + ebx*4], ecx
mov ebx, dword ptr [ebp - 010h]
jne short loc_78cad2
mov ebx, dword ptr [ebx + 014h]
mov ecx, dword ptr [ebx + ecx*4]
mov edx, dword ptr [esi + 010h]
mov edx, dword ptr [eax + edx*1]
mov dword ptr [ecx + 01Ch], edx
mov edx, dword ptr [esi + 010h]
mov ebx, dword ptr [esi + 8]
mov edx, dword ptr [eax + edx*1]
mov ebx, dword ptr [eax + ebx*1]
mov ecx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ecx + 014h]
mov edx, dword ptr [ecx + edx*4]
mov ecx, dword ptr [ecx + ebx*4]
mov ecx, dword ptr [ecx + 018h]
or dword ptr [edx + 018h], ecx
mov ecx, dword ptr [esi + 010h]
or dword ptr [eax + ecx*1], 0FFFFFFFFh
mov ecx, dword ptr [esi + 8]
or dword ptr [eax + ecx*1], 0FFFFFFFFh
mov ebx, dword ptr [ebp - 010h]
loc_78cad2:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
loc_78cad8:
cmp eax, dword ptr [esi + 0Ch]
jb short loc_78ca7a
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [edi + 0Ch]
jb short loc_78ca72
loc_78cae8:
inc dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 8]
cmp eax, dword ptr [esi + 0Ch]
jb near ptr loc_78c972
loc_78caf7:
xor edi, edi
xor ecx, ecx
cmp dword ptr [esi + 0Ch], edi
jbe short loc_78cb1e
loc_78cb00:
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [eax + edi*4]
cmp edx, -1
je short loc_78cb18
mov dword ptr [eax + ecx*4], edx
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax + edi*4]
mov dword ptr [eax + ecx*4], edx
inc ecx
loc_78cb18:
inc edi
cmp edi, dword ptr [esi + 0Ch]
jb short loc_78cb00
loc_78cb1e:
cmp ecx, dword ptr [esi + 0Ch]
je short loc_78cb48
mov edx, ecx
and edx, 0FFFFFFh
mov eax, ecx
or edx, 010000000h
neg eax
sbb eax, eax
and eax, edx
mov dword ptr [esi], eax
mov dword ptr [esi + 0Ch], ecx
mov dword ptr [esi + 4], ecx
mov dword ptr [ebp - 01Ch], 1
loc_78cb48:
inc dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [ebx + 0Ch]
jb near ptr loc_78c94c
cmp dword ptr [ebp - 01Ch], 0
pop edi
jne short loc_78cb63
loc_78cb5e:
xor eax, eax
inc eax
jmp short loc_78cb6c
loc_78cb63:
mov ecx, ebx
call near ptr sub_789901
xor eax, eax
loc_78cb6c:
pop esi
loc_78cb6d:
pop ebx
leave
ret
.text ends
end
