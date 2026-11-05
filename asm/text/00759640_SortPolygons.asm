.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _SortPolygons
public loc_75966f
public loc_75969f
public loc_7596a7
public loc_7596b1
public loc_7596df
public loc_7596e7
public loc_7596f1
.text segment byte public use32 'CODE'
_SortPolygons:
sub esp, 0Ch
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push ebp
push esi
mov eax, dword ptr [eax]
mov ecx, dword ptr [ecx]
push edi
xor edi, edi
mov esi, dword ptr [eax + 8]
mov ebp, dword ptr [ecx + 8]
cmp esi, ebp
mov dword ptr [esp + 020h], edi
mov dword ptr [esp + 01Ch], edi
jne short loc_75966f
pop edi
pop esi
xor eax, eax
pop ebp
add esp, 0Ch
ret
loc_75966f:
push ebx
cmp esi, edi
mov bl, 0FFh
je short loc_7596b1
mov edx, dword ptr [esi]
cmp edx, edi
je short loc_7596a7
mov edi, dword ptr [edx]
mov dl, byte ptr [edi + 023h]
and edx, 0Fh
shl edx, 8
cmp edx, 0100h
je short loc_75969f
cmp edx, 0300h
je short loc_75969f
cmp edx, 0500h
jne short loc_7596a7
loc_75969f:
mov dword ptr [esp + 024h], 010h
loc_7596a7:
cmp byte ptr [esi + 7], bl
je short loc_7596b1
or dword ptr [esp + 024h], 010h
loc_7596b1:
test ebp, ebp
je short loc_7596f1
mov edx, dword ptr [ebp]
test edx, edx
je short loc_7596e7
mov esi, dword ptr [edx]
mov dl, byte ptr [esi + 023h]
and edx, 0Fh
shl edx, 8
cmp edx, 0100h
je short loc_7596df
cmp edx, 0300h
je short loc_7596df
cmp edx, 0500h
jne short loc_7596e7
loc_7596df:
mov dword ptr [esp + 020h], 010h
loc_7596e7:
cmp byte ptr [ebp + 7], bl
je short loc_7596f1
or dword ptr [esp + 020h], 010h
loc_7596f1:
mov bx, word ptr [eax + 0Eh]
mov dx, word ptr [ecx + 0Ch]
mov si, word ptr [eax + 0Ch]
mov di, word ptr [ecx + 0Eh]
mov bp, word ptr [eax + 012h]
mov ax, word ptr [eax + 010h]
mov word ptr [esp + 010h], bx
mov bx, word ptr [ecx + 012h]
mov cx, word ptr [ecx + 010h]
mov dword ptr [esp + 014h], eax
cmp ax, cx
mov dword ptr [esp + 018h], ebp
sbb eax, eax
and eax, 8
cmp bp, bx
sbb ebp, ebp
and ebp, 4
or eax, ebp
cmp word ptr [esp + 010h], di
sbb ebp, ebp
and ebp, 2
or eax, ebp
cmp si, dx
sbb ebp, ebp
neg ebp
or eax, ebp
mov ebp, dword ptr [esp + 020h]
or eax, ebp
cmp cx, word ptr [esp + 014h]
mov dword ptr [esp + 020h], eax
sbb eax, eax
and eax, 8
cmp bx, word ptr [esp + 018h]
pop ebx
sbb ecx, ecx
and ecx, 4
or eax, ecx
cmp di, word ptr [esp + 0Ch]
pop edi
sbb ecx, ecx
and ecx, 2
or eax, ecx
cmp dx, si
mov esi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
sbb edx, edx
neg edx
or eax, edx
or eax, esi
pop esi
sub eax, ecx
pop ebp
add esp, 0Ch
ret
db 090h,090h
.text ends
end
