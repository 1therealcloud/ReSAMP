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
extern _memmove:near
extern aDebugInfoExcee:byte
extern gta_empty_string:byte
extern sub_7858e9:near
extern sub_789a10:near
extern sub_7acfd4:near
extern sub_7af4cf:near
extern sub_7af7a1:near
extern unk_8de0e8:byte
public sub_7b2c7b
public loc_7b2d78
public loc_7b2d9c
public loc_7b2dd4
public loc_7b2e2a
public loc_7b2e3b
public loc_7b2e4e
public loc_7b2e51
public loc_7b2e68
public loc_7b2e8f
public loc_7b2ed9
public loc_7b2ef1
public loc_7b2efa
public loc_7b2f4a
public loc_7b2f82
public loc_7b2fa8
public loc_7b2fb5
public loc_7b2fd5
public loc_7b2fe0
public loc_7b2ffc
public loc_7b3018
public loc_7b3020
public loc_7b302a
public loc_7b3070
public loc_7b30a8
public loc_7b30de
public loc_7b30e6
public loc_7b30ed
public loc_7b3125
public loc_7b3144
public loc_7b3167
public loc_7b31a8
public loc_7b3221
public loc_7b3237
public loc_7b326b
public loc_7b3274
public loc_7b3288
public loc_7b328b
.text segment byte public use32 'CODE'
sub_7b2c7b:
push ebp
mov ebp, esp
sub esp, 06Ch
push ebx
push esi
push edi
mov ebx, ecx
push 047554244h
lea ecx, [ebp - 044h]
call near ptr ??0CCommentBlock@D3DXShader@@QAE@K@Z
push 0Ah
pop ecx
push 028h
xor esi, esi
xor eax, eax
lea edi, [ebp - 06Ch]
rep stosd
pop eax
push esi
push 1
push eax
mov dword ptr [ebp - 06Ch], eax
lea eax, [ebp - 06Ch]
push eax
lea ecx, [ebp - 044h]
mov dword ptr [ebp - 01Ch], esi
mov dword ptr [ebp - 014h], esi
mov dword ptr [ebp - 020h], esi
mov dword ptr [ebp - 018h], esi
mov dword ptr [ebp - 010h], esi
mov dword ptr [ebp - 8], esi
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
cmp eax, esi
mov dword ptr [ebp - 0Ch], eax
jl near ptr loc_7b328b
mov eax, dword ptr [ebx + 0BCh]
cmp eax, esi
mov dword ptr [ebp - 058h], eax
je near ptr loc_7b3144
shl eax, 2
push eax
call near ptr _Znwj
mov edi, eax
cmp edi, esi
pop ecx
mov dword ptr [ebp - 01Ch], edi
je near ptr loc_7b326b
mov ecx, dword ptr [ebp - 058h]
xor eax, eax
rep stosd
mov eax, dword ptr [ebp - 058h]
shl eax, 3
push eax
call near ptr _Znwj
cmp eax, esi
pop ecx
mov dword ptr [ebp - 014h], eax
je near ptr loc_7b326b
mov ecx, dword ptr [ebp - 058h]
mov edi, dword ptr [ebp - 014h]
shl ecx, 3
mov dword ptr [ebp - 030h], ecx
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [ebp - 058h]
shl eax, 4
push eax
call near ptr _Znwj
cmp eax, esi
pop ecx
mov dword ptr [ebp - 010h], eax
je near ptr loc_7b326b
mov ecx, dword ptr [ebp - 058h]
mov edi, dword ptr [ebp - 010h]
shl ecx, 4
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
cmp dword ptr [ebp - 058h], esi
mov dword ptr [ebp - 4], esi
jbe near ptr loc_7b2e68
mov edi, dword ptr [ebp - 014h]
add edi, 2
loc_7b2d78:
db 066h,081h,0Fh,0FFh,0FFh ; or word ptr [edi], 0xffff
and word ptr [edi - 2], 0
mov eax, dword ptr [ebx + 0B8h]
mov eax, dword ptr [eax + esi*1 + 4]
lea ecx, [esi + 8]
mov dword ptr [edi + 2], eax
mov dword ptr [ebp - 024h], ecx
mov dword ptr [ebp - 028h], 4
loc_7b2d9c:
mov eax, dword ptr [ebx + 0B8h]
mov eax, dword ptr [ecx + eax*1]
cmp eax, -1
je short loc_7b2dd4
mov edx, dword ptr [ebx + 014h]
mov eax, dword ptr [edx + eax*4]
cmp dword ptr [eax + 044h], 0
mov edx, dword ptr [ebp - 4]
mov dword ptr [eax + 058h], edx
je short loc_7b2dd4
mov eax, dword ptr [ebx + 0B8h]
mov eax, dword ptr [ecx + eax*1]
mov ecx, dword ptr [ebp - 010h]
mov edx, dword ptr [ebp - 8]
inc dword ptr [ebp - 8]
mov dword ptr [ecx + edx*4], eax
mov ecx, dword ptr [ebp - 024h]
loc_7b2dd4:
add ecx, 4
dec dword ptr [ebp - 028h]
mov dword ptr [ebp - 024h], ecx
jne short loc_7b2d9c
mov eax, dword ptr [ebx + 0B8h]
mov eax, dword ptr [esi + eax*1]
test eax, eax
je short loc_7b2e51
mov ax, word ptr [eax + 014h]
mov word ptr [edi - 2], ax
mov eax, dword ptr [ebx + 0B8h]
mov eax, dword ptr [eax + esi*1]
mov eax, dword ptr [eax + 010h]
test eax, eax
je short loc_7b2e51
lea ecx, [ebp - 02Ch]
push ecx
push 7
push -1
push eax
lea ecx, [ebp - 044h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
jl near ptr loc_7b328b
mov ecx, dword ptr [ebp - 02Ch]
xor eax, eax
cmp dword ptr [ebp - 060h], eax
mov dword ptr [ebp - 028h], eax
jbe short loc_7b2e3b
loc_7b2e2a:
mov edx, dword ptr [ebp - 01Ch]
cmp dword ptr [edx + eax*4], ecx
je short loc_7b2e3b
inc eax
cmp eax, dword ptr [ebp - 060h]
mov dword ptr [ebp - 028h], eax
jb short loc_7b2e2a
loc_7b2e3b:
mov edx, dword ptr [ebp - 060h]
cmp eax, edx
jne short loc_7b2e4e
mov eax, dword ptr [ebp - 01Ch]
mov dword ptr [eax + edx*4], ecx
inc dword ptr [ebp - 060h]
mov eax, dword ptr [ebp - 028h]
loc_7b2e4e:
mov word ptr [edi], ax
loc_7b2e51:
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
add esi, 018h
add edi, 8
cmp eax, dword ptr [ebp - 058h]
jb near ptr loc_7b2d78
xor esi, esi
loc_7b2e68:
mov eax, dword ptr [ebp - 060h]
cmp eax, esi
je short loc_7b2e8f
lea ecx, [ebp - 05Ch]
push ecx
push 1
shl eax, 2
push eax
push dword ptr [ebp - 01Ch]
lea ecx, [ebp - 044h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
cmp eax, esi
mov dword ptr [ebp - 0Ch], eax
jl near ptr loc_7b328b
loc_7b2e8f:
lea eax, [ebp - 054h]
push eax
push 1
push dword ptr [ebp - 030h]
lea ecx, [ebp - 044h]
push dword ptr [ebp - 014h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
cmp eax, esi
mov dword ptr [ebp - 0Ch], eax
jl near ptr loc_7b328b
cmp dword ptr [ebp - 8], esi
je near ptr loc_7b3144
mov esi, dword ptr [ebp - 010h]
push ebx
push dword ptr [ebp - 8]
push esi
push offset sub_7acfd4
call near ptr sub_7858e9
xor eax, eax
inc eax
cmp dword ptr [ebp - 8], eax
mov dword ptr [ebp - 050h], eax
mov ecx, eax
jbe short loc_7b2efa
mov eax, dword ptr [ebx + 014h]
loc_7b2ed9:
mov edx, dword ptr [esi + ecx*4 - 4]
mov edx, dword ptr [eax + edx*4]
mov edi, dword ptr [esi + ecx*4]
mov edi, dword ptr [eax + edi*4]
mov edx, dword ptr [edx + 044h]
cmp edx, dword ptr [edi + 044h]
je short loc_7b2ef1
inc dword ptr [ebp - 050h]
loc_7b2ef1:
inc ecx
cmp ecx, dword ptr [ebp - 8]
jb short loc_7b2ed9
mov eax, dword ptr [ebp - 050h]
loc_7b2efa:
lea eax, [eax + eax*4]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 020h], eax
je near ptr loc_7b326b
mov edx, dword ptr [ebp - 050h]
mov edi, dword ptr [ebp - 020h]
lea edx, [edx + edx*4]
shl edx, 2
mov ecx, edx
mov esi, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, esi
and ecx, 3
rep stosb
xor eax, eax
cmp dword ptr [ebp - 050h], eax
mov dword ptr [ebp - 034h], edx
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 024h], eax
jbe near ptr loc_7b3125
mov esi, dword ptr [ebp - 020h]
add esi, 0Ch
loc_7b2f4a:
mov ecx, dword ptr [ebp - 010h]
mov eax, dword ptr [ebp - 4]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov edi, dword ptr [eax + 044h]
mov eax, dword ptr [edi + 020h]
test eax, eax
mov dword ptr [ebp - 028h], edi
je short loc_7b2f82
lea ecx, [esi - 0Ch]
push ecx
push 7
push -1
push eax
lea ecx, [ebp - 044h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp - 0Ch], eax
jl near ptr loc_7b328b
loc_7b2f82:
mov eax, dword ptr [edi + 014h]
mov eax, dword ptr [eax + 018h]
test eax, eax
je short loc_7b2fa8
lea ecx, [esi - 8]
push ecx
push 7
push -1
push eax
lea ecx, [ebp - 044h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp - 0Ch], eax
jl near ptr loc_7b328b
loc_7b2fa8:
mov eax, dword ptr [edi + 010h]
cmp eax, 1
je short loc_7b2fb5
cmp eax, 2
jne short loc_7b2fd5
loc_7b2fb5:
mov eax, dword ptr [edi + 018h]
lea ecx, [esi - 4]
push ecx
push 1
push dword ptr [eax + 020h]
lea eax, [ebp - 044h]
push eax
call near ptr sub_7af4cf
test eax, eax
mov dword ptr [ebp - 0Ch], eax
jl near ptr loc_7b328b
loc_7b2fd5:
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp - 8]
mov dword ptr [ebp - 02Ch], eax
jae short loc_7b302a
loc_7b2fe0:
mov eax, dword ptr [ebp - 4]
mov edx, dword ptr [ebp - 010h]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [ecx + eax*4]
cmp edi, dword ptr [eax + 044h]
jne short loc_7b302a
mov eax, dword ptr [eax + 058h]
mov dword ptr [ebp - 030h], eax
jmp short loc_7b3018
loc_7b2ffc:
mov eax, dword ptr [ebp - 4]
mov edx, dword ptr [ebp - 010h]
mov eax, dword ptr [edx + eax*4]
mov eax, dword ptr [ecx + eax*4]
cmp edi, dword ptr [eax + 044h]
jne short loc_7b3020
mov edx, dword ptr [ebp - 030h]
cmp edx, dword ptr [eax + 058h]
jne short loc_7b3020
inc dword ptr [ebp - 4]
loc_7b3018:
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp - 8]
jb short loc_7b2ffc
loc_7b3020:
mov eax, dword ptr [ebp - 8]
inc dword ptr [esi]
cmp dword ptr [ebp - 4], eax
jb short loc_7b2fe0
loc_7b302a:
mov eax, dword ptr [esi]
lea eax, [eax + eax*2]
shl eax, 2
push eax
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [ebp - 018h], eax
je near ptr loc_7b326b
mov eax, dword ptr [esi]
mov edi, dword ptr [ebp - 018h]
lea ecx, [eax + eax*2]
shl ecx, 2
mov dword ptr [ebp - 0Ch], ecx
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
mov eax, dword ptr [ebp - 02Ch]
and dword ptr [esi], 0
cmp eax, dword ptr [ebp - 8]
mov dword ptr [ebp - 4], eax
jae short loc_7b30ed
loc_7b3070:
mov ecx, dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [ebx + 014h]
mov eax, dword ptr [ecx + eax*4]
mov ecx, dword ptr [ebp - 028h]
cmp ecx, dword ptr [eax + 044h]
jne short loc_7b30ed
mov ecx, dword ptr [eax + 058h]
mov eax, dword ptr [esi]
mov edx, dword ptr [ebp - 018h]
lea eax, [eax + eax*2]
mov dword ptr [edx + eax*4], ecx
mov dword ptr [ebp - 030h], ecx
mov ecx, dword ptr [esi]
lea ecx, [ecx + ecx*2]
or eax, 0FFFFFFFFh
lea edi, [edx + ecx*4 + 4]
stosd
stosd
jmp short loc_7b30de
loc_7b30a8:
mov edi, dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + edi*4]
mov edi, dword ptr [ebx + 014h]
mov eax, dword ptr [edi + eax*4]
mov edi, dword ptr [ebp - 028h]
cmp edi, dword ptr [eax + 044h]
jne short loc_7b30e6
mov edi, dword ptr [ebp - 030h]
cmp edi, dword ptr [eax + 058h]
jne short loc_7b30e6
mov ecx, dword ptr [esi]
mov edi, dword ptr [eax + 0Ch]
mov ax, word ptr [eax + 048h]
inc dword ptr [ebp - 4]
lea ecx, [ecx + ecx*2]
lea ecx, [edi + ecx*2]
mov word ptr [edx + ecx*2 + 4], ax
loc_7b30de:
mov ecx, dword ptr [ebp - 8]
cmp dword ptr [ebp - 4], ecx
jb short loc_7b30a8
loc_7b30e6:
inc dword ptr [esi]
cmp dword ptr [ebp - 4], ecx
jb short loc_7b3070
loc_7b30ed:
lea eax, [esi + 4]
push eax
push 0Bh
push dword ptr [ebp - 0Ch]
lea ecx, [ebp - 044h]
push dword ptr [ebp - 018h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp - 0Ch], eax
jl near ptr loc_7b328b
and dword ptr [ebp - 018h], 0
inc dword ptr [ebp - 024h]
mov eax, dword ptr [ebp - 024h]
add esi, 014h
cmp eax, dword ptr [ebp - 050h]
jb near ptr loc_7b2f4a
mov edx, dword ptr [ebp - 034h]
loc_7b3125:
lea eax, [ebp - 04Ch]
push eax
push 1
push edx
push dword ptr [ebp - 020h]
lea ecx, [ebp - 044h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp - 0Ch], eax
jl near ptr loc_7b328b
xor esi, esi
loc_7b3144:
mov eax, dword ptr [ebx + 048h]
cmp eax, esi
je short loc_7b3167
lea ecx, [ebp - 048h]
push ecx
push 7
push -1
push eax
lea ecx, [ebp - 044h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
cmp eax, esi
mov dword ptr [ebp - 0Ch], eax
jl near ptr loc_7b328b
loc_7b3167:
mov eax, dword ptr [ebx + 0C4h]
cmp eax, esi
je short loc_7b31a8
lea ecx, [ebp - 064h]
push ecx
push 5
push dword ptr [ebx + 0C8h]
lea ecx, [ebp - 044h]
push eax
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
jl near ptr loc_7b328b
push esi
push 5
push 1
push offset gta_empty_string
lea ecx, [ebp - 044h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
jl near ptr loc_7b328b
loc_7b31a8:
lea eax, [ebp - 068h]
push eax
push 5
push -1
push dword ptr ds:[unk_8de0e8]
lea ecx, [ebp - 044h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
jl near ptr loc_7b328b
lea ecx, [ebp - 044h]
call near ptr ?SizeInDwords@CCommentBlock@D3DXShader@@QAEIXZ
mov edi, eax
cmp edi, 08000h
ja near ptr loc_7b3274
push edi
mov ecx, ebx
call near ptr sub_7af7a1
cmp eax, esi
mov dword ptr [ebp - 0Ch], eax
jl near ptr loc_7b328b
mov ecx, dword ptr [ebx + 0A4h]
mov eax, dword ptr [ebx + 0A0h]
lea ecx, [ecx*4 - 4]
push ecx
lea ecx, [eax + 4]
push ecx
lea eax, [eax + edi*4 + 4]
push eax
call near ptr _memmove
add esp, 0Ch
xor ecx, ecx
cmp dword ptr [ebp - 058h], esi
jbe short loc_7b3237
mov eax, dword ptr [ebp - 014h]
add eax, 4
loc_7b3221:
mov edx, dword ptr [ebx + 0B4h]
add edx, edi
shl edx, 2
add dword ptr [eax], edx
inc ecx
add eax, 8
cmp ecx, dword ptr [ebp - 058h]
jb short loc_7b3221
loc_7b3237:
mov eax, dword ptr [ebx + 0A0h]
push edi
add eax, 4
push eax
lea ecx, [ebp - 044h]
call near ptr ?WriteComment@CCommentBlock@D3DXShader@@QAEJPAKI@Z
cmp eax, esi
mov dword ptr [ebp - 0Ch], eax
jl short loc_7b328b
add dword ptr [ebx + 0A4h], edi
mov eax, dword ptr [ebx + 0A4h]
add dword ptr [ebx + 0B4h], edi
mov dword ptr [ebx + 0B0h], eax
jmp short loc_7b3288
loc_7b326b:
mov dword ptr [ebp - 0Ch], 08007000Eh
jmp short loc_7b328b
loc_7b3274:
push offset aDebugInfoExcee
push 011C3h
push esi
push ebx
call near ptr sub_789a10
add esp, 010h
loc_7b3288:
mov dword ptr [ebp - 0Ch], esi
loc_7b328b:
push dword ptr [ebp - 01Ch]
call near ptr _ZdlPv
push dword ptr [ebp - 014h]
call near ptr _ZdlPv
push dword ptr [ebp - 020h]
call near ptr _ZdlPv
push dword ptr [ebp - 018h]
call near ptr _ZdlPv
push dword ptr [ebp - 010h]
call near ptr _ZdlPv
add esp, 014h
lea ecx, [ebp - 044h]
call near ptr ??1CCommentBlock@D3DXShader@@QAE@XZ
mov eax, dword ptr [ebp - 0Ch]
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
