.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CMemoryMgr4FreeEPv:near
extern _ZN10CMemoryMgr6MallocEj:near
extern __ftol2:near
extern unk_858b34:byte
extern unk_858b8c:byte
extern unk_858bf8:byte
extern unk_85c6d8:byte
public sub_4d0f40
public loc_4d0f70
public loc_4d0f85
public loc_4d0fa0
public loc_4d1047
public loc_4d105e
public loc_4d106a
public loc_4d1074
public loc_4d108b
public loc_4d10a0
public loc_4d110d
public loc_4d1123
public loc_4d112a
public loc_4d1142
public loc_4d114a
.text segment byte public use32 'CODE'
sub_4d0f40:
push ecx
push ebx
mov ebx, ecx
mov ax, word ptr [ebx + 6]
test ax, ax
je near ptr loc_4d114a
mov cl, byte ptr [ebx + 4]
push ebp
shr cl, 1
push esi
test cl, 1
mov ecx, dword ptr [esp + 014h]
push edi
je near ptr loc_4d106a
test ecx, ecx
je short loc_4d0f70
mov dword ptr [esp + 010h], ecx
jmp short loc_4d0f85
loc_4d0f70:
movsx edx, ax
shl edx, 4
push 0
push edx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [esp + 010h], eax
loc_4d0f85:
mov esi, dword ptr [ebx + 8]
xor ebp, ebp
cmp word ptr [ebx + 6], bp
jle near ptr loc_4d1047
mov edi, dword ptr [esp + 010h]
add edi, 0Eh
add esi, 01Ch
mov edi, edi
loc_4d0fa0:
fld dword ptr [esi - 01Ch]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi - 0Eh], ax
fld dword ptr [esi - 018h]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi - 0Ch], ax
fld dword ptr [esi - 014h]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi - 0Ah], ax
fld dword ptr [esi - 010h]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi - 8], ax
fld dword ptr [esi - 0Ch]
fmul dword ptr ds:[unk_858b34]
fadd dword ptr ds:[unk_858b8c]
call near ptr __ftol2
mov word ptr [edi - 6], ax
fld dword ptr [esi - 8]
fmul dword ptr ds:[unk_85c6d8]
call near ptr __ftol2
mov word ptr [edi - 4], ax
fld dword ptr [esi - 4]
fmul dword ptr ds:[unk_85c6d8]
call near ptr __ftol2
mov word ptr [edi - 2], ax
fld dword ptr [esi]
fmul dword ptr ds:[unk_85c6d8]
call near ptr __ftol2
mov word ptr [edi], ax
movsx eax, word ptr [ebx + 6]
inc ebp
add esi, 020h
add edi, 010h
cmp ebp, eax
jl near ptr loc_4d0fa0
loc_4d1047:
mov cl, byte ptr [ebx + 4]
shr cl, 3
test cl, 1
jne short loc_4d105e
mov edx, dword ptr [ebx + 8]
push edx
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_4d105e:
mov eax, dword ptr [esp + 010h]
mov dword ptr [ebx + 8], eax
jmp near ptr loc_4d112a
loc_4d106a:
test ecx, ecx
je short loc_4d1074
mov dword ptr [esp + 010h], ecx
jmp short loc_4d108b
loc_4d1074:
movsx eax, ax
lea ecx, [eax + eax*4]
shl ecx, 1
push 0
push ecx
call near ptr _ZN10CMemoryMgr6MallocEj
add esp, 8
mov dword ptr [esp + 010h], eax
loc_4d108b:
mov esi, dword ptr [ebx + 8]
xor ebp, ebp
cmp word ptr [ebx + 6], bp
jle short loc_4d110d
mov edi, dword ptr [esp + 010h]
add edi, 4
add esi, 8
loc_4d10a0:
fld dword ptr [esi - 8]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi - 4], ax
fld dword ptr [esi - 4]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi - 2], ax
fld dword ptr [esi]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi], ax
fld dword ptr [esi + 4]
fmul dword ptr ds:[unk_858bf8]
call near ptr __ftol2
mov word ptr [edi + 2], ax
fld dword ptr [esi + 8]
fmul dword ptr ds:[unk_858b34]
fadd dword ptr ds:[unk_858b8c]
call near ptr __ftol2
mov word ptr [edi + 4], ax
movsx edx, word ptr [ebx + 6]
inc ebp
add esi, 014h
add edi, 0Ah
cmp ebp, edx
jl short loc_4d10a0
loc_4d110d:
mov al, byte ptr [ebx + 4]
shr al, 3
test al, 1
jne short loc_4d1123
mov ecx, dword ptr [ebx + 8]
push ecx
call near ptr _ZN10CMemoryMgr4FreeEPv
add esp, 4
loc_4d1123:
mov edx, dword ptr [esp + 010h]
mov dword ptr [ebx + 8], edx
loc_4d112a:
mov eax, dword ptr [esp + 018h]
test eax, eax
pop edi
pop esi
pop ebp
je short loc_4d1142
or byte ptr [ebx + 4], 8
or byte ptr [ebx + 4], 4
pop ebx
pop ecx
ret 4
loc_4d1142:
and byte ptr [ebx + 4], 0F7h
or byte ptr [ebx + 4], 4
loc_4d114a:
pop ebx
pop ecx
ret 4
db 090h
.text ends
end
