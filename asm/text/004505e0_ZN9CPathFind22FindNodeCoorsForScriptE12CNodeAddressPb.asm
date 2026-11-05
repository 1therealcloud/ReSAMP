.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern CVector__Add:near
extern CVector__Scale_0:near
extern fZero:byte
extern sub_44e480:near
extern unk_858620:byte
extern unk_859aa8:byte
extern unk_96f854:byte
public _ZN9CPathFind22FindNodeCoorsForScriptE12CNodeAddressPb
public loc_450614
public loc_45062f
public loc_450647
public loc_4506ea
public loc_4506ee
public loc_450754
public loc_45075e
.text segment byte public use32 'CODE'
_ZN9CPathFind22FindNodeCoorsForScriptE12CNodeAddressPb:
mov eax, dword ptr [esp + 8]
sub esp, 024h
push ebx
push ebp
push esi
push edi
mov edi, ecx
xor ecx, ecx
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
je near ptr loc_450754
movzx edx, ax
cmp dword ptr [edi + edx*4 + 0804h], ecx
je near ptr loc_450754
mov eax, dword ptr [esp + 040h]
cmp eax, ecx
je short loc_450614
mov byte ptr [eax], 1
loc_450614:
mov eax, dword ptr [esp + 03Ch]
mov esi, dword ptr [edi + edx*4 + 0804h]
shr eax, 010h
imul eax, eax, 01Ch
mov bl, byte ptr [esi + eax*1 + 016h]
add esi, eax
db 03Ah,0D9h ; cmp bl, cl
jne short loc_450647
loc_45062f:
mov edi, dword ptr [esp + 038h]
push edi
mov ecx, esi
call near ptr CPathNode__GetCoors
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 0Ch
loc_450647:
test byte ptr [esi + 018h], 0Fh
je short loc_45062f
mov ebp, dword ptr [edx*4 + unk_96f854]
movsx eax, word ptr [eax + ebp*1 + 010h]
mov edx, dword ptr [edi + edx*4 + 0A44h]
mov eax, dword ptr [edx + eax*4]
mov dword ptr [esp + 03Ch], eax
movzx eax, ax
mov eax, dword ptr [edi + eax*4 + 0804h]
cmp eax, ecx
je short loc_45062f
movzx edi, word ptr [esp + 03Eh]
imul edi, edi, 01Ch
lea ecx, [esp + 010h]
add edi, eax
push ecx
mov ecx, edi
call near ptr CPathNode__GetCoors
lea edx, [esp + 01Ch]
push edx
mov ecx, esi
mov ebp, eax
call near ptr CPathNode__GetCoors
fld dword ptr [ebp]
mov ecx, edi
fsub dword ptr [eax]
lea eax, [esp + 01Ch]
push eax
fstp dword ptr [esp + 014h]
call near ptr CPathNode__GetCoors
lea ecx, [esp + 028h]
push ecx
mov ecx, esi
mov edi, eax
call near ptr CPathNode__GetCoors
fld dword ptr [edi + 4]
fsub dword ptr [eax + 4]
lea ecx, [esp + 010h]
fstp dword ptr [esp + 014h]
call near ptr sub_44e480
fld dword ptr [esp + 010h]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_4506ea
fchs
fld dword ptr [esp + 014h]
fchs
jmp short loc_4506ee
loc_4506ea:
fld dword ptr [esp + 014h]
loc_4506ee:
fchs
movzx edx, bl
fstp dword ptr [esp + 010h]
mov dword ptr [esp + 03Ch], edx
push ecx
fstp dword ptr [esp + 018h]
lea eax, [esp + 014h]
fild dword ptr [esp + 040h]
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 01Ch], 0
fmul dword ptr ds:[unk_858620]
fadd dword ptr ds:[unk_859aa8]
fstp dword ptr [esp]
push eax
push ecx
call near ptr CVector__Scale_0
add esp, 0Ch
push eax
lea edx, [esp + 020h]
push edx
mov ecx, esi
call near ptr CPathNode__GetCoors
mov esi, dword ptr [esp + 03Ch]
push eax
push esi
call near ptr CVector__Add
add esp, 0Ch
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
add esp, 024h
ret 0Ch
loc_450754:
mov eax, dword ptr [esp + 040h]
cmp eax, ecx
je short loc_45075e
mov byte ptr [eax], cl
loc_45075e:
mov eax, dword ptr [esp + 038h]
pop edi
pop esi
pop ebp
mov dword ptr [eax], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax + 8], ecx
pop ebx
add esp, 024h
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
