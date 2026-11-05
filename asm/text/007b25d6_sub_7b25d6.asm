.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CCommentBlock@D3DXShader@@QAE@K@Z:near
extern ??1CCommentBlock@D3DXShader@@QAE@XZ:near
extern ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z:near
extern ?SizeInDwords@CCommentBlock@D3DXShader@@QAEIXZ:near
extern ?WriteComment@CCommentBlock@D3DXShader@@QAEJPAKI@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern __snprintf:near
extern _memmove:near
extern aC_S:byte
extern aConstantTableI:byte
extern sub_7899a1:near
extern sub_7af4cf:near
extern sub_7af7a1:near
extern unk_858c54:byte
extern unk_8de0e8:byte
public sub_7b25d6
public loc_7b2658
public loc_7b267c
public loc_7b268c
public loc_7b2694
public loc_7b26e9
public loc_7b271d
public loc_7b272a
public loc_7b2734
public loc_7b2738
public loc_7b2743
public loc_7b274f
public loc_7b275f
public loc_7b2765
public loc_7b2778
public loc_7b27a7
public loc_7b27ec
public loc_7b27f8
public loc_7b2806
public loc_7b282c
public loc_7b282f
public loc_7b2847
public loc_7b2865
public loc_7b2869
public loc_7b286e
public loc_7b2880
public loc_7b2886
public loc_7b288d
public loc_7b28a2
public loc_7b28a5
public loc_7b28b4
public loc_7b292c
public loc_7b2960
public loc_7b298a
public loc_7b29c9
public loc_7b29cc
public loc_7b2a0d
public loc_7b2a6f
public loc_7b2a93
public loc_7b2ae5
public loc_7b2b0a
public loc_7b2b1f
public loc_7b2b24
public loc_7b2b2e
public loc_7b2b30
public loc_7b2b33
public loc_7b2b41
public loc_7b2b63
public loc_7b2b75
public loc_7b2c28
public loc_7b2c2f
public loc_7b2c49
.text segment byte public use32 'CODE'
sub_7b25d6:
push ebp
mov ebp, esp
sub esp, 0158h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0ECh]
neg eax
sbb eax, eax
and eax, 040CF503h
push edi
add eax, 042415443h
push eax
lea ecx, [ebp - 044h]
call near ptr ??0CCommentBlock@D3DXShader@@QAE@K@Z
mov ecx, dword ptr [esi + 030h]
xor eax, eax
lea edi, [ebp - 058h]
stosd
stosd
stosd
stosd
push 014h
stosd
pop eax
xor ebx, ebx
push ebx
push 1
push eax
mov dword ptr [ebp - 058h], eax
lea eax, [ebp - 058h]
mov dword ptr [ebp - 050h], ecx
push eax
lea ecx, [ebp - 044h]
mov dword ptr [ebp - 02Ch], ebx
mov dword ptr [ebp - 01Ch], ebx
mov dword ptr [ebp - 028h], ebx
mov dword ptr [ebp - 020h], ebx
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
mov edi, eax
cmp edi, ebx
jl near ptr loc_7b2c49
xor eax, eax
cmp dword ptr [esi + 8], eax
mov dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 4], eax
jbe short loc_7b2694
mov eax, dword ptr [esi + 8]
mov ebx, dword ptr [esi + 010h]
mov edi, dword ptr [esi + 014h]
mov dword ptr [ebp - 8], eax
loc_7b2658:
mov eax, dword ptr [edi]
mov ecx, dword ptr [eax]
mov ecx, dword ptr [ebx + ecx*4]
mov ecx, dword ptr [ecx + 4]
test ch, 1
je short loc_7b268c
test cl, cl
js short loc_7b268c
and ecx, 040h
jne short loc_7b267c
mov edx, dword ptr [eax + 8]
inc edx
cmp edx, dword ptr [ebp - 010h]
jbe short loc_7b267c
mov dword ptr [ebp - 010h], edx
loc_7b267c:
test ecx, ecx
je short loc_7b268c
mov eax, dword ptr [eax + 8]
inc eax
cmp eax, dword ptr [ebp - 4]
jbe short loc_7b268c
mov dword ptr [ebp - 4], eax
loc_7b268c:
add edi, 4
dec dword ptr [ebp - 8]
jne short loc_7b2658
loc_7b2694:
mov ecx, dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 4]
add eax, ecx
mov edi, eax
shl edi, 2
push edi
mov dword ptr [ebp - 8], eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 01Ch], eax
je near ptr loc_7b2c28
push edi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 020h], eax
je near ptr loc_7b2c28
mov ebx, dword ptr [ebp - 01Ch]
and dword ptr [ebp - 0Ch], 0
mov ecx, edi
mov edx, ecx
shr ecx, 2
xor eax, eax
mov edi, ebx
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
cmp dword ptr [esi + 8], 0
jbe short loc_7b2743
loc_7b26e9:
mov ecx, dword ptr [ebp - 0Ch]
mov eax, dword ptr [esi + 014h]
mov eax, dword ptr [eax + ecx*4]
cmp dword ptr [eax + 044h], 0
mov ecx, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov edi, dword ptr [edx + ecx*4]
je short loc_7b2738
cmp dword ptr [eax + 4], -1
jne short loc_7b2738
mov edx, dword ptr [edi + 4]
test dh, 1
je short loc_7b2738
test dl, dl
js short loc_7b2738
test dl, 040h
mov ecx, dword ptr [eax + 8]
je short loc_7b271d
add ecx, dword ptr [ebp - 010h]
loc_7b271d:
mov edi, dword ptr [eax + 054h]
shr edi, 2
mov edx, ecx
sub edx, edi
inc ecx
jmp short loc_7b2734
loc_7b272a:
dec ecx
cmp dword ptr [ebx + ecx*4], 0
jne short loc_7b2738
mov dword ptr [ebx + ecx*4], eax
loc_7b2734:
cmp ecx, edx
ja short loc_7b272a
loc_7b2738:
inc dword ptr [ebp - 0Ch]
mov eax, dword ptr [ebp - 0Ch]
cmp eax, dword ptr [esi + 8]
jb short loc_7b26e9
loc_7b2743:
xor edx, edx
xor ecx, ecx
cmp dword ptr [ebp - 8], edx
mov dword ptr [ebp - 0Ch], edx
jbe short loc_7b2765
loc_7b274f:
mov eax, dword ptr [ebx + ecx*4]
cmp eax, edx
je short loc_7b275f
mov edi, dword ptr [ebp - 0Ch]
inc dword ptr [ebp - 0Ch]
mov dword ptr [ebx + edi*4], eax
loc_7b275f:
inc ecx
cmp ecx, dword ptr [ebp - 8]
jb short loc_7b274f
loc_7b2765:
xor ecx, ecx
xor eax, eax
cmp dword ptr [ebp - 0Ch], edx
mov dword ptr [ebp - 018h], edx
mov dword ptr [ebp - 4], ecx
jbe near ptr loc_7b27f8
loc_7b2778:
test eax, eax
je short loc_7b27a7
mov ecx, dword ptr [ebx + ecx*4]
mov edx, dword ptr [ecx]
cmp edx, dword ptr [eax]
jne short loc_7b27a7
mov edx, dword ptr [ecx + 044h]
cmp edx, dword ptr [eax + 044h]
jne short loc_7b27a7
mov edx, dword ptr [ecx + 054h]
mov ecx, dword ptr [ecx + 8]
mov edi, dword ptr [eax + 8]
shr edx, 2
sub ecx, edx
mov edx, dword ptr [eax + 054h]
shr edx, 2
sub edi, edx
cmp ecx, edi
je short loc_7b27ec
loc_7b27a7:
mov edi, dword ptr [ebp - 4]
mov eax, dword ptr [ebx + edi*4]
test eax, eax
je short loc_7b27ec
mov ecx, dword ptr [eax + 044h]
cmp dword ptr [ecx + 4], 5
jne short loc_7b27ec
mov edx, dword ptr [ecx + 014h]
test edx, edx
je short loc_7b27ec
cmp dword ptr [edx + 4], 2
jne short loc_7b27ec
mov ecx, dword ptr [ecx + 018h]
test ecx, ecx
je short loc_7b27ec
cmp dword ptr [ecx + 4], 0Ah
jne short loc_7b27ec
cmp dword ptr [edx + 010h], 9
jne short loc_7b27ec
cmp dword ptr [edx + 018h], 0
je short loc_7b27ec
mov edx, dword ptr [ebp - 018h]
mov ecx, dword ptr [ebp - 020h]
inc dword ptr [ebp - 018h]
mov dword ptr [ecx + edx*4], edi
loc_7b27ec:
mov ecx, dword ptr [ebp - 4]
inc ecx
cmp ecx, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 4], ecx
jb short loc_7b2778
loc_7b27f8:
and dword ptr [ebp - 014h], 0
cmp dword ptr [ebp - 018h], 0
jbe near ptr loc_7b28b4
loc_7b2806:
mov ecx, dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 020h]
mov eax, dword ptr [eax + ecx*4]
mov dword ptr [ebp - 4], eax
mov eax, dword ptr [ebx + eax*4]
mov dword ptr [ebp - 030h], eax
mov eax, dword ptr [eax + 044h]
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 018h]
xor edi, edi
test ecx, ecx
mov dword ptr [ebp - 024h], eax
jbe short loc_7b28a5
jmp short loc_7b282f
loc_7b282c:
mov ebx, dword ptr [ebp - 01Ch]
loc_7b282f:
mov eax, dword ptr [ebp - 020h]
mov eax, dword ptr [eax + edi*4]
mov eax, dword ptr [ebx + eax*4]
mov ecx, dword ptr [ebp - 024h]
mov dword ptr [ebp - 8], eax
mov eax, dword ptr [eax + 044h]
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 018h]
loc_7b2847:
mov bl, byte ptr [ecx]
mov dl, bl
cmp bl, byte ptr [eax]
jne short loc_7b2869
test dl, dl
je short loc_7b2865
mov bl, byte ptr [ecx + 1]
mov dl, bl
cmp bl, byte ptr [eax + 1]
jne short loc_7b2869
inc ecx
inc ecx
inc eax
inc eax
test dl, dl
jne short loc_7b2847
loc_7b2865:
xor eax, eax
jmp short loc_7b286e
loc_7b2869:
sbb eax, eax
sbb eax, -1
loc_7b286e:
test eax, eax
jl short loc_7b2886
jg short loc_7b2880
mov eax, dword ptr [ebp - 030h]
mov eax, dword ptr [eax]
mov ecx, dword ptr [ebp - 8]
cmp eax, dword ptr [ecx]
jb short loc_7b2886
loc_7b2880:
inc edi
cmp edi, dword ptr [ebp - 014h]
jb short loc_7b282c
loc_7b2886:
mov eax, dword ptr [ebp - 014h]
cmp eax, edi
jbe short loc_7b28a2
loc_7b288d:
mov ecx, dword ptr [ebp - 020h]
mov edx, dword ptr [ecx + eax*4 - 4]
mov dword ptr [ecx + eax*4], edx
dec eax
cmp eax, edi
ja short loc_7b288d
mov eax, dword ptr [ebp - 4]
mov dword ptr [ecx + edi*4], eax
loc_7b28a2:
mov ebx, dword ptr [ebp - 01Ch]
loc_7b28a5:
inc dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 014h]
cmp eax, dword ptr [ebp - 018h]
jb near ptr loc_7b2806
loc_7b28b4:
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 078h]
add eax, dword ptr [ebp - 018h]
mov dword ptr [ebp - 8], eax
je near ptr loc_7b2b75
mov ebx, eax
lea ebx, [ebx + ebx*4]
shl ebx, 2
push ebx
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 02Ch], eax
je near ptr loc_7b2c28
mov edi, dword ptr [ebp - 02Ch]
mov ecx, ebx
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
lea eax, [ebp - 048h]
push eax
push 1
push ebx
push dword ptr [ebp - 02Ch]
lea ecx, [ebp - 044h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
mov edi, eax
test edi, edi
jl near ptr loc_7b2c49
mov eax, dword ptr [ebp - 8]
and dword ptr [ebp - 014h], 0
cmp dword ptr [ebp - 018h], 0
mov dword ptr [ebp - 04Ch], eax
jbe near ptr loc_7b2b75
mov ebx, dword ptr [ebp - 02Ch]
add ebx, 6
loc_7b292c:
cmp dword ptr [esi + 0ECh], 0
mov ecx, dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 020h]
lea eax, [eax + ecx*4]
mov ecx, dword ptr [ebp - 01Ch]
mov dword ptr [ebp - 024h], eax
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax + 044h]
mov ecx, dword ptr [eax + 018h]
mov eax, dword ptr [eax + 014h]
mov eax, dword ptr [eax + 018h]
mov dword ptr [ebp - 010h], ecx
jne short loc_7b2960
lea ecx, [ebx - 6]
push ecx
push 7
jmp short loc_7b298a
loc_7b2960:
push eax
push offset aC_S
lea eax, [ebp - 0158h]
push 0FFh
push eax
call near ptr __snprintf
add esp, 010h
and byte ptr [ebp - 05Ah], 0
lea eax, [ebx - 6]
push eax
push 6
lea eax, [ebp - 0158h]
loc_7b298a:
push -1
lea ecx, [ebp - 044h]
push eax
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
mov edi, eax
test edi, edi
jl near ptr loc_7b2c49
mov eax, dword ptr [ebp - 024h]
mov eax, dword ptr [eax]
lea edi, [eax + 1]
cmp edi, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 8], 1
jae short loc_7b2a0d
mov ecx, dword ptr [ebp - 01Ch]
lea ecx, [ecx + eax*4]
mov edx, dword ptr [ecx]
add ecx, 4
mov dword ptr [ebp - 034h], edx
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp - 030h], ecx
jmp short loc_7b29cc
loc_7b29c9:
mov edx, dword ptr [ebp - 034h]
loc_7b29cc:
mov ecx, dword ptr [ecx]
mov edi, dword ptr [edx]
cmp edi, dword ptr [ecx]
jne short loc_7b2a0d
mov edi, dword ptr [edx + 044h]
cmp edi, dword ptr [ecx + 044h]
jne short loc_7b2a0d
mov edi, dword ptr [ecx + 054h]
mov ecx, dword ptr [ecx + 8]
shr edi, 2
sub ecx, edi
mov edi, dword ptr [edx + 054h]
mov edx, dword ptr [edx + 8]
shr edi, 2
sub edx, edi
cmp edx, ecx
jne short loc_7b2a0d
inc dword ptr [ebp - 8]
inc dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 030h]
mov edx, dword ptr [ebp - 4]
add ecx, 4
cmp edx, dword ptr [ebp - 0Ch]
mov dword ptr [ebp - 030h], ecx
jb short loc_7b29c9
loc_7b2a0d:
mov ecx, dword ptr [ebp - 01Ch]
mov eax, dword ptr [ecx + eax*4]
mov eax, dword ptr [eax]
mov edx, dword ptr [esi + 010h]
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [eax + 4]
shr eax, 6
and eax, 1
or eax, 2
mov word ptr [ebx - 2], ax
mov eax, dword ptr [ebp - 024h]
mov eax, dword ptr [eax]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [eax + 054h]
mov ax, word ptr [eax + 8]
shr ecx, 2
sub ax, cx
mov word ptr [ebx], ax
mov ax, word ptr [ebp - 8]
mov word ptr [ebx + 2], ax
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + 020h]
test eax, eax
je short loc_7b2a6f
lea ecx, [ebx + 6]
push ecx
push 1
push eax
lea eax, [ebp - 044h]
push eax
call near ptr sub_7af4cf
mov edi, eax
test edi, edi
jl near ptr loc_7b2c49
loc_7b2a6f:
mov eax, dword ptr [ebp - 010h]
cmp dword ptr [eax + 030h], 0
je short loc_7b2a93
mov edx, dword ptr [esi]
lea eax, [ebx - 6]
push eax
push dword ptr [ebp - 010h]
mov ecx, esi
call dword ptr [edx + 080h]
mov edi, eax
test edi, edi
jl near ptr loc_7b2c49
loc_7b2a93:
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + 034h]
test eax, eax
je near ptr loc_7b2b63
add eax, 3
and eax, 0FFFFFFFCh
shl eax, 2
push eax
mov dword ptr [ebp - 024h], eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 028h], eax
je near ptr loc_7b2c28
mov ecx, dword ptr [ebp - 024h]
mov edi, dword ptr [ebp - 028h]
and dword ptr [ebp - 4], 0
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [ebp - 010h]
cmp dword ptr [eax + 034h], 0
jbe short loc_7b2b41
mov edx, dword ptr [ebp - 028h]
loc_7b2ae5:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 038h]
shl ecx, 2
mov eax, dword ptr [ecx + eax*1]
test eax, eax
je short loc_7b2b33
mov edi, dword ptr [eax]
sub edi, 0
je short loc_7b2b24
dec edi
je short loc_7b2b1f
dec edi
je short loc_7b2b0a
dec edi
jne short loc_7b2b33
fld qword ptr [eax + 8]
jmp short loc_7b2b30
loc_7b2b0a:
mov eax, dword ptr [eax + 8]
test eax, eax
mov dword ptr [ebp - 034h], eax
fild dword ptr [ebp - 034h]
jge short loc_7b2b30
fadd dword ptr ds:[unk_858c54]
jmp short loc_7b2b30
loc_7b2b1f:
fild dword ptr [eax + 8]
jmp short loc_7b2b30
loc_7b2b24:
cmp dword ptr [eax + 8], 0
je short loc_7b2b2e
fld1
jmp short loc_7b2b30
loc_7b2b2e:
fldz
loc_7b2b30:
fstp dword ptr [ecx + edx*1]
loc_7b2b33:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebp - 4]
cmp ecx, dword ptr [eax + 034h]
jb short loc_7b2ae5
loc_7b2b41:
lea eax, [ebx + 0Ah]
push eax
push 0Bh
push dword ptr [ebp - 024h]
lea ecx, [ebp - 044h]
push dword ptr [ebp - 028h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
mov edi, eax
test edi, edi
jl near ptr loc_7b2c49
and dword ptr [ebp - 028h], 0
loc_7b2b63:
inc dword ptr [ebp - 014h]
mov eax, dword ptr [ebp - 014h]
add ebx, 014h
cmp eax, dword ptr [ebp - 018h]
jb near ptr loc_7b292c
loc_7b2b75:
push dword ptr [ebp - 018h]
mov eax, dword ptr [esi]
push dword ptr [ebp - 02Ch]
lea ecx, [ebp - 044h]
push ecx
mov ecx, esi
call dword ptr [eax + 07Ch]
mov edi, eax
test edi, edi
jl near ptr loc_7b2c49
lea eax, [ebp - 054h]
push eax
push 5
push -1
push dword ptr ds:[unk_8de0e8]
lea ecx, [ebp - 044h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
jl near ptr loc_7b2c49
lea ecx, [ebp - 044h]
call near ptr ?SizeInDwords@CCommentBlock@D3DXShader@@QAEIXZ
mov ebx, eax
cmp ebx, 08000h
ja short loc_7b2c2f
push ebx
mov ecx, esi
call near ptr sub_7af7a1
mov edi, eax
test edi, edi
jl short loc_7b2c49
mov ecx, dword ptr [esi + 0A4h]
mov eax, dword ptr [esi + 0A0h]
lea ecx, [ecx*4 - 4]
push ecx
lea ecx, [eax + 4]
push ecx
lea eax, [eax + ebx*4 + 4]
push eax
call near ptr _memmove
mov eax, dword ptr [esi + 0A0h]
add esp, 0Ch
push ebx
add eax, 4
push eax
lea ecx, [ebp - 044h]
call near ptr ?WriteComment@CCommentBlock@D3DXShader@@QAEJPAKI@Z
mov edi, eax
test edi, edi
jl short loc_7b2c49
add dword ptr [esi + 0A4h], ebx
mov eax, dword ptr [esi + 0A4h]
add dword ptr [esi + 0B4h], ebx
mov dword ptr [esi + 0B0h], eax
xor edi, edi
jmp short loc_7b2c49
loc_7b2c28:
mov edi, 08007000Eh
jmp short loc_7b2c49
loc_7b2c2f:
push offset aConstantTableI
push 011C4h
push 0
push esi
call near ptr sub_7899a1
add esp, 010h
mov edi, 080004005h
loc_7b2c49:
push dword ptr [ebp - 02Ch]
call near ptr _ZdlPv
push dword ptr [ebp - 01Ch]
call near ptr _ZdlPv
push dword ptr [ebp - 028h]
call near ptr _ZdlPv
push dword ptr [ebp - 020h]
call near ptr _ZdlPv
add esp, 010h
lea ecx, [ebp - 044h]
call near ptr ??1CCommentBlock@D3DXShader@@QAE@XZ
mov eax, edi
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
