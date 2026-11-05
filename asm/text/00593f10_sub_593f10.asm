.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c11PlaceObjectEhP11Furniture_cffff:near
extern _ZN18FurnitureManager_c12GetFurnitureEiish:near
extern g_subGroupStore:byte
extern unk_858b8c:byte
extern unk_85991c:byte
public sub_593f10
public loc_593f3b
public loc_593f4b
public loc_593f59
.text segment byte public use32 'CODE'
sub_593f10:
push ecx
fild dword ptr [esp + 014h]
mov eax, dword ptr [esp + 010h]
test eax, eax
push esi
fstp dword ptr [esp + 4]
mov esi, ecx
fild dword ptr [esp + 01Ch]
fstp dword ptr [esp + 018h]
je short loc_593f4b
cmp eax, 2
je short loc_593f4b
cmp eax, 1
je short loc_593f3b
cmp eax, 3
jne short loc_593f59
loc_593f3b:
fld dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 018h]
jmp short loc_593f59
loc_593f4b:
fld dword ptr [esp + 4]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
loc_593f59:
mov eax, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 010h]
xor ecx, ecx
mov cl, byte ptr [eax + 01Fh]
mov eax, dword ptr [esp + 0Ch]
push ecx
push -1
push edx
push eax
mov ecx, offset g_subGroupStore
call near ptr _ZN18FurnitureManager_c12GetFurnitureEiish
fild dword ptr [esp + 020h]
push ecx
mov ecx, esi
fmul dword ptr ds:[unk_85991c]
fstp dword ptr [esp]
push 03F000000h
fld dword ptr [esp + 020h]
sub esp, 8
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 4]
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push eax
push 1
call near ptr _ZN10Interior_c11PlaceObjectEhP11Furniture_cffff
pop esi
pop ecx
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
