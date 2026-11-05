.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern g_numSoundChannelsUsed:byte
extern unk_858c58:byte
public _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
public loc_4eeb40
public loc_4eeb57
public loc_4eeb7c
public loc_4eeb90
public loc_4eebb1
public loc_4eebba
public loc_4eebc9
public loc_4eec17
public loc_4eec2d
public loc_4eec46
public loc_4eec54
public loc_4eec62
public loc_4eec6e
.text segment byte public use32 'CODE'
_ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb:
sub esp, 010h
push ebx
push ebp
push esi
push edi
mov edi, ecx
mov al, byte ptr [edi + 0808h]
test al, al
mov byte ptr [esp + 013h], 0
je near ptr loc_4eec6e
mov al, byte ptr [edi + 0814h]
test al, al
jne near ptr loc_4eec6e
mov ebx, dword ptr [esp + 024h]
mov eax, dword ptr [ebx]
lea ecx, [esp + 018h]
push ecx
push ebx
call dword ptr [eax + 024h]
test byte ptr [esp + 018h], 1
je near ptr loc_4eec6e
mov edx, dword ptr [ebx]
lea eax, [esp + 01Ch]
push eax
push ebx
call dword ptr [edx + 018h]
fild dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858c58]
fst dword ptr [esp + 014h]
fcomp dword ptr [esp + 028h]
fnstsw ax
test ah, 044h
jnp near ptr loc_4eec54
fld dword ptr [esp + 014h]
fsub dword ptr [esp + 028h]
fabs
fcomp dword ptr ds:[unk_858c58]
fnstsw ax
test ah, 5
jnp near ptr loc_4eec54
mov ebp, dword ptr [edi + 0818h]
xor ecx, ecx
test ebp, ebp
jle near ptr loc_4eec46
mov esi, dword ptr [esp + 030h]
lea eax, [edi + 020h]
mov edi, edi
loc_4eeb40:
mov edx, dword ptr [eax]
test edx, edx
jne short loc_4eeb57
mov dl, byte ptr [esp + 013h]
test dl, dl
jne short loc_4eeb7c
mov byte ptr [esp + 013h], 1
mov esi, ecx
jmp short loc_4eeb7c
loc_4eeb57:
cmp edx, 1
jne short loc_4eeb7c
cmp dword ptr [eax - 018h], ebx
jne short loc_4eeb7c
mov ebx, dword ptr [edi + 0810h]
mov edx, dword ptr [eax + 4]
sub edx, ebx
movsx ebx, word ptr [esp + 02Ch]
add edx, ebx
cmp edx, 1
mov ebx, dword ptr [esp + 024h]
ja short loc_4eebb1
loc_4eeb7c:
inc ecx
add eax, 020h
cmp ecx, ebp
jl short loc_4eeb40
mov al, byte ptr [esp + 013h]
test al, al
je near ptr loc_4eec46
loc_4eeb90:
shl esi, 5
mov eax, dword ptr [esi + edi*1 + 020h]
add esi, edi
cmp eax, 1
jne short loc_4eebba
mov al, byte ptr [esi + 01Ch]
test al, al
je short loc_4eebc9
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret 010h
loc_4eebb1:
mov esi, ecx
mov byte ptr [esp + 013h], 1
jmp short loc_4eeb90
loc_4eebba:
inc dword ptr ds:[g_numSoundChannelsUsed]
mov eax, dword ptr [ebx]
push ebx
call dword ptr [eax + 4]
mov dword ptr [esi + 8], ebx
loc_4eebc9:
mov eax, dword ptr [esp + 028h]
fld dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 014h]
fsub dword ptr [esp + 014h]
mov dword ptr [esi + 010h], eax
movsx eax, word ptr [esp + 02Ch]
cmp eax, -2
mov edx, ecx
mov dword ptr [esi + 018h], ecx
mov cl, byte ptr [esp + 030h]
mov dword ptr [esi + 0Ch], edx
fstp dword ptr [esi + 014h]
mov byte ptr [esi + 01Ch], cl
je short loc_4eec17
cmp eax, -1
jne short loc_4eec2d
mov dl, byte ptr [esp + 018h]
and dl, 8
sub dl, 8
neg dl
sbb edx, edx
and edx, 0Ah
add edx, 014h
mov dword ptr [esp + 02Ch], edx
jmp short loc_4eec2d
loc_4eec17:
mov al, byte ptr [esp + 018h]
and al, 8
sub al, 8
neg al
sbb eax, eax
and eax, 8
add eax, 014h
mov dword ptr [esp + 02Ch], eax
loc_4eec2d:
mov cx, word ptr [esp + 02Ch]
mov word ptr [esi + 01Eh], cx
mov edx, dword ptr [edi + 0810h]
mov dword ptr [esi + 024h], edx
mov dword ptr [esi + 020h], 1
loc_4eec46:
mov al, byte ptr [esp + 013h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 010h
loc_4eec54:
mov al, byte ptr [esp + 030h]
test al, al
je short loc_4eec62
mov eax, dword ptr [ebx]
push ebx
call dword ptr [eax + 048h]
loc_4eec62:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret 010h
loc_4eec6e:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 010h
ret 010h
db 090h,090h,090h,090h,090h,090h
.text ends
end
