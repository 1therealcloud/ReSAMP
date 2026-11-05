.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CQuadTreeNode__allocate:near
extern _ZN13CQuadTreeNode20ms_pQuadTreeNodePoolE:byte
extern _ZN18CPtrNodeSingleLinknwEj:near
extern sub_5526a0:near
extern unk_858b8c:byte
public _ZN13CQuadTreeNode7AddItemEPvRK5CRect
public loc_552d01
public loc_552d13
public loc_552d20
public loc_552d66
public loc_552d7a
public loc_552d8c
public loc_552da0
public loc_552db4
public loc_552dc6
public loc_552dd8
public loc_552e26
public loc_552e28
public loc_552e2c
public loc_552e3b
public loc_552e50
.text segment byte public use32 'CODE'
_ZN13CQuadTreeNode7AddItemEPvRK5CRect:
sub esp, 010h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 024h]
test eax, eax
jne short loc_552d13
push 8
call near ptr _ZN18CPtrNodeSingleLinknwEj
add esp, 4
test eax, eax
je short loc_552d01
mov ecx, dword ptr [esp + 018h]
mov dword ptr [eax], ecx
mov edx, dword ptr [esi + 010h]
mov dword ptr [eax + 4], edx
mov dword ptr [esi + 010h], eax
pop esi
add esp, 010h
ret 8
loc_552d01:
mov edx, dword ptr [esi + 010h]
xor eax, eax
mov dword ptr [eax + 4], edx
mov dword ptr [esi + 010h], eax
pop esi
add esp, 010h
ret 8
loc_552d13:
push ebp
mov ebp, dword ptr [esp + 020h]
push edi
xor edi, edi
jmp short loc_552d20
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_552d20:
push edi
push ebp
mov ecx, esi
call near ptr sub_5526a0
test al, al
db 0Fh,084h,0Ah,01h,00h,00h ; je 0x552e3b
mov eax, dword ptr [esi + edi*4 + 014h]
test eax, eax
db 0Fh,085h,0EFh,00h,00h,00h ; jne 0x552e2c
cmp edi, 3
mov eax, esi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 0Ch], ecx
mov ecx, dword ptr [eax + 8]
mov dword ptr [esp + 010h], edx
mov edx, dword ptr [eax + 0Ch]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
db 077h,079h ; ja 0x552dd8
db 0FFh,024h,0BDh ; jmp dword ptr [edi*4 + 0x552e50]
dd offset loc_552e50
loc_552d66:
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 014h]
jmp short loc_552d8c
loc_552d7a:
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
loc_552d8c:
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 018h]
jmp short loc_552dd8
loc_552da0:
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 014h]
jmp short loc_552dc6
loc_552db4:
fld dword ptr [esp + 0Ch]
fadd dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
loc_552dc6:
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 010h]
loc_552dd8:
mov ecx, dword ptr ds:[_ZN13CQuadTreeNode20ms_pQuadTreeNodePoolE]
call near ptr _CPool_CQuadTreeNode__allocate
test eax, eax
je short loc_552e26
mov ecx, dword ptr [esi + 024h]
mov ebp, dword ptr [esp + 0Ch]
mov edx, eax
mov dword ptr [edx], ebp
mov ebp, dword ptr [esp + 010h]
mov dword ptr [edx + 4], ebp
mov ebp, dword ptr [esp + 014h]
mov dword ptr [edx + 8], ebp
mov ebp, dword ptr [esp + 018h]
mov dword ptr [edx + 0Ch], ebp
mov ebp, dword ptr [esp + 024h]
dec ecx
mov dword ptr [eax + 010h], 0
mov dword ptr [eax + 024h], ecx
xor ecx, ecx
mov dword ptr [eax + 014h], ecx
mov dword ptr [eax + 018h], ecx
mov dword ptr [eax + 01Ch], ecx
mov dword ptr [eax + 020h], ecx
jmp short loc_552e28
loc_552e26:
xor eax, eax
loc_552e28:
mov dword ptr [esi + edi*4 + 014h], eax
loc_552e2c:
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [esi + edi*4 + 014h]
push ebp
push edx
db 0E8h,095h,0FEh,0FFh,0FFh ; call 0x552cd0
loc_552e3b:
inc edi
cmp edi, 4
db 0Fh,08Ch,0DBh,0FEh,0FFh,0FFh ; jl 0x552d20
pop edi
pop ebp
pop esi
add esp, 010h
ret 8
mov edi, edi
loc_552e50:
dd offset loc_552d66
dd offset loc_552d7a
dd offset loc_552da0
dd offset loc_552db4
.text ends
end
