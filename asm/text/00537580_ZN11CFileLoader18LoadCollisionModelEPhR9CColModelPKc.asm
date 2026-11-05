.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ColBox__set:near
extern _ZN10CColSphere3SetEfRK7CVectorhhh:near
extern _ZN10CMemoryMgr6MallocEj:near
extern _ZN14CCollisionDataC2Ev:near
extern _Znwj:near
extern __ftol2:near
extern _eh_handler_537580:near
extern unk_858bf4:byte
public _ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc
public loc_537616
public loc_537618
public loc_537650
public loc_537685
public loc_537688
public loc_5376a1
public loc_5376a4
public loc_5376d8
public loc_53770c
public loc_53770f
public loc_53774a
public loc_53786c
public loc_537880
public loc_5378cf
public loc_5378d2
public loc_537900
public loc_537946
public loc_53794c
public loc_53794f
public loc_537979
public loc_53797d
.text segment byte public use32 'CODE'
_ZN11CFileLoader18LoadCollisionModelEPhR9CColModelPKc:
push -1
push offset _eh_handler_537580
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 8
push ebx
push ebp
push esi
push edi
mov ebp, dword ptr [esp + 02Ch]
mov esi, dword ptr [esp + 028h]
mov eax, dword ptr [esi]
mov dword ptr [ebp + 024h], eax
add esi, 4
mov edx, esi
mov eax, dword ptr [edx]
lea ecx, [ebp + 018h]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
add esi, 0Ch
mov eax, esi
mov edx, dword ptr [eax]
mov ecx, ebp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
add esi, 0Ch
mov edx, esi
mov eax, dword ptr [edx]
lea ecx, [ebp + 0Ch]
mov dword ptr [ecx], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edx + 8]
push 030h
mov dword ptr [ecx + 8], edx
add esi, 0Ch
call near ptr _Znwj
add esp, 4
mov dword ptr [esp + 028h], eax
xor ebx, ebx
cmp eax, ebx
mov dword ptr [esp + 020h], ebx
je short loc_537616
mov ecx, eax
call near ptr _ZN14CCollisionDataC2Ev
mov edi, eax
jmp short loc_537618
loc_537616:
xor edi, edi
loc_537618:
mov dword ptr [ebp + 02Ch], edi
mov ax, word ptr [esi]
add esi, 4
cmp ax, bx
mov dword ptr [esp + 020h], 0FFFFFFFFh
mov word ptr [edi], ax
jle short loc_537685
movsx eax, ax
lea ecx, [eax + eax*4]
shl ecx, 2
push ebx
push ecx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
xor ebp, ebp
cmp word ptr [edi], bx
mov dword ptr [edi + 8], eax
jle short loc_537688
mov edi, edi
loc_537650:
xor edx, edx
mov dl, byte ptr [esi + 013h]
xor eax, eax
mov al, byte ptr [esi + 011h]
xor ecx, ecx
mov cl, byte ptr [esi + 010h]
push edx
lea edx, [esi + 4]
push eax
mov eax, dword ptr [esi]
push ecx
mov ecx, dword ptr [edi + 8]
push edx
push eax
add ecx, ebx
call near ptr _ZN10CColSphere3SetEfRK7CVectorhhh
movsx ecx, word ptr [edi]
add esi, 014h
inc ebp
add ebx, 014h
cmp ebp, ecx
jl short loc_537650
xor ebx, ebx
jmp short loc_537688
loc_537685:
mov dword ptr [edi + 8], ebx
loc_537688:
mov dl, byte ptr [esi]
mov al, dl
add esi, 4
test al, al
mov byte ptr [edi + 6], dl
jle short loc_5376a1
movsx eax, dl
lea eax, [eax + eax*2]
lea esi, [esi + eax*8]
jmp short loc_5376a4
loc_5376a1:
mov dword ptr [edi + 010h], ebx
loc_5376a4:
mov byte ptr [edi + 6], 0
mov dword ptr [edi + 010h], ebx
mov cx, word ptr [esi]
mov ax, cx
add esi, 4
cmp ax, bx
mov word ptr [edi + 2], cx
jle short loc_53770c
movsx edx, ax
imul edx, edx, 01Ch
push ebx
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
xor ebp, ebp
cmp word ptr [edi + 2], bx
mov dword ptr [edi + 0Ch], eax
jle short loc_53770f
loc_5376d8:
xor eax, eax
mov al, byte ptr [esi + 01Bh]
xor ecx, ecx
mov cl, byte ptr [esi + 019h]
xor edx, edx
mov dl, byte ptr [esi + 018h]
push eax
lea eax, [esi + 0Ch]
push ecx
mov ecx, dword ptr [edi + 0Ch]
push edx
push eax
push esi
add ecx, ebx
call near ptr ColBox__set
movsx ecx, word ptr [edi + 2]
add esi, 01Ch
inc ebp
add ebx, 01Ch
cmp ebp, ecx
jl short loc_5376d8
xor ebx, ebx
jmp short loc_53770f
loc_53770c:
mov dword ptr [edi + 0Ch], ebx
loc_53770f:
mov ebp, dword ptr [esi]
add esi, 4
cmp ebp, ebx
mov dword ptr [esp + 014h], ebp
jle near ptr loc_5378cf
lea edx, [ebp + ebp*2]
shl edx, 1
push ebx
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
mov dword ptr [edi + 014h], eax
xor eax, eax
add esp, 8
cmp ebp, 4
mov dword ptr [esp + 028h], eax
jl near ptr loc_53786c
mov dword ptr [esp + 010h], 3
loc_53774a:
fld dword ptr [esi]
mov ebp, dword ptr [edi + 014h]
fmul dword ptr ds:[unk_858bf4]
add ebp, ebx
call near ptr __ftol2
mov word ptr [ebp], ax
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov word ptr [ebp + 2], ax
fld dword ptr [esi + 8]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov word ptr [ebp + 4], ax
fld dword ptr [esi + 0Ch]
mov eax, dword ptr [edi + 014h]
fmul dword ptr ds:[unk_858bf4]
lea ebp, [eax + ebx*1 + 6]
call near ptr __ftol2
mov word ptr [ebp], ax
fld dword ptr [esi + 010h]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov word ptr [ebp + 2], ax
fld dword ptr [esi + 014h]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov word ptr [ebp + 4], ax
fld dword ptr [esi + 018h]
mov ecx, dword ptr [edi + 014h]
fmul dword ptr ds:[unk_858bf4]
lea ebp, [ecx + ebx*1 + 0Ch]
call near ptr __ftol2
mov word ptr [ebp], ax
fld dword ptr [esi + 01Ch]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov word ptr [ebp + 2], ax
fld dword ptr [esi + 020h]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov word ptr [ebp + 4], ax
fld dword ptr [esi + 024h]
fmul dword ptr ds:[unk_858bf4]
mov ebp, dword ptr [edi + 014h]
lea eax, [ebx + 012h]
add ebp, eax
call near ptr __ftol2
mov word ptr [ebp], ax
fld dword ptr [esi + 028h]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov word ptr [ebp + 2], ax
fld dword ptr [esi + 02Ch]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov ecx, dword ptr [esp + 028h]
add ecx, 4
mov word ptr [ebp + 4], ax
mov eax, dword ptr [esp + 010h]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [esp + 014h]
add eax, 4
add ebx, 018h
add esi, 030h
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_53774a
mov eax, dword ptr [esp + 028h]
mov ebp, ecx
xor ebx, ebx
loc_53786c:
cmp eax, ebp
jge short loc_5378d2
lea ebx, [eax + eax*2]
shl ebx, 1
sub ebp, eax
mov dword ptr [esp + 028h], ebp
jmp short loc_537880
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_537880:
fld dword ptr [esi]
mov ebp, dword ptr [edi + 014h]
fmul dword ptr ds:[unk_858bf4]
add ebp, ebx
call near ptr __ftol2
mov word ptr [ebp], ax
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov word ptr [ebp + 2], ax
fld dword ptr [esi + 8]
fmul dword ptr ds:[unk_858bf4]
call near ptr __ftol2
mov word ptr [ebp + 4], ax
mov eax, dword ptr [esp + 028h]
add esi, 0Ch
add ebx, 6
dec eax
mov dword ptr [esp + 028h], eax
jne short loc_537880
xor ebx, ebx
jmp short loc_5378d2
loc_5378cf:
mov dword ptr [edi + 014h], ebx
loc_5378d2:
mov dx, word ptr [esi]
mov ax, dx
add esi, 4
cmp ax, bx
mov word ptr [edi + 4], dx
jle short loc_53794c
movsx eax, ax
shl eax, 3
push ebx
push eax
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
xor ecx, ecx
cmp word ptr [edi + 4], bx
mov dword ptr [edi + 018h], eax
jle short loc_537946
nop
loc_537900:
mov eax, dword ptr [esi + 8]
mov bp, word ptr [esi]
mov dl, byte ptr [esi + 0Fh]
mov bl, byte ptr [esi + 0Ch]
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [esi + 4]
mov dword ptr [esp + 028h], eax
mov eax, dword ptr [edi + 018h]
lea eax, [eax + ecx*8]
mov word ptr [eax], bp
mov bp, word ptr [esp + 028h]
mov word ptr [eax + 2], bp
mov bp, word ptr [esp + 014h]
mov word ptr [eax + 4], bp
mov byte ptr [eax + 6], bl
mov byte ptr [eax + 7], dl
movsx edx, word ptr [edi + 4]
inc ecx
add esi, 010h
cmp ecx, edx
jl short loc_537900
xor ebx, ebx
loc_537946:
mov word ptr [edi + 4], cx
jmp short loc_53794f
loc_53794c:
mov dword ptr [edi + 018h], ebx
loc_53794f:
mov dl, byte ptr [edi + 7]
mov eax, dword ptr [esp + 02Ch]
and dl, 0FBh
mov byte ptr [edi + 7], dl
mov dword ptr [edi + 02Ch], ebx
mov dword ptr [edi + 028h], ebx
mov ecx, dword ptr [eax + 02Ch]
mov dword ptr [ecx + 024h], ebx
cmp word ptr [edi], bx
jne short loc_537979
cmp word ptr [edi + 2], bx
jne short loc_537979
cmp word ptr [edi + 4], bx
je short loc_53797d
loc_537979:
or byte ptr [eax + 029h], 1
loc_53797d:
mov ecx, dword ptr [esp + 018h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 014h
ret
.text ends
end
