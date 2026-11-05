.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_c11GetNumItemsEv:near
extern _ZN6List_c13GetItemOffsetEhi:near
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
public _ZN19FurnitureSubGroup_c12GetFurnitureEsh
public loc_590f00
public loc_590f16
public loc_590f64
public loc_590f71
public loc_590f7c
public loc_590f87
public loc_590fb3
public loc_590fc2
public loc_590fc9
public loc_590fcb
.text segment byte public use32 'CODE'
_ZN19FurnitureSubGroup_c12GetFurnitureEsh:
push ebx
push esi
mov esi, ecx
mov cx, word ptr [esp + 0Ch]
cmp cx, -1
jle short loc_590f16
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je near ptr loc_590fc9
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_590f00:
cmp word ptr [eax + 0Ah], cx
je near ptr loc_590fcb
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_590f00
pop esi
pop ebx
ret 8
loc_590f16:
mov bl, byte ptr [esp + 010h]
movzx eax, bl
cmp eax, -1
jne short loc_590f64
add esi, 0Ch
mov ecx, esi
call near ptr _ZN6List_c11GetNumItemsEv
mov dword ptr [esp + 0Ch], eax
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 010h], eax
fild dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b14]
fild dword ptr [esp + 0Ch]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
push eax
push 1
mov ecx, esi
call near ptr _ZN6List_c13GetItemOffsetEhi
pop esi
pop ebx
ret 8
loc_590f64:
mov eax, dword ptr [esi + 0Ch]
xor ecx, ecx
test eax, eax
mov dword ptr [esp + 010h], ecx
je short loc_590f87
loc_590f71:
cmp bl, byte ptr [eax + 0Eh]
jb short loc_590f7c
cmp bl, byte ptr [eax + 0Fh]
ja short loc_590f7c
inc ecx
loc_590f7c:
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_590f71
mov dword ptr [esp + 010h], ecx
loc_590f87:
call near ptr _rand
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b14]
fimul dword ptr [esp + 010h]
call near ptr __ftol2
mov edx, eax
mov eax, dword ptr [esi + 0Ch]
xor ecx, ecx
test eax, eax
je short loc_590fc9
loc_590fb3:
cmp bl, byte ptr [eax + 0Eh]
jb short loc_590fc2
cmp bl, byte ptr [eax + 0Fh]
ja short loc_590fc2
cmp ecx, edx
je short loc_590fcb
inc ecx
loc_590fc2:
mov eax, dword ptr [eax + 4]
test eax, eax
jne short loc_590fb3
loc_590fc9:
xor eax, eax
loc_590fcb:
pop esi
pop ebx
ret 8
.text ends
end
