.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity:near
extern fOne:byte
extern unk_858b8c:byte
public sub_5974e0
public loc_597528
public loc_597550
public loc_597578
public loc_5975b4
.text segment byte public use32 'CODE'
sub_5974e0:
mov edx, dword ptr [esp + 4]
lea eax, [edx - 2]
and eax, 3
test edx, edx
jne short loc_597528
mov edx, dword ptr [esp + 0Ch]
push edx
push eax
mov eax, dword ptr [ecx + 014h]
movzx edx, byte ptr [eax + 3]
dec edx
mov dword ptr [esp + 014h], edx
sub esp, 8
fild dword ptr [esp + 01Ch]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 018h]
fadd dword ptr ds:[unk_858b8c]
fstp dword ptr [esp]
push 1
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
ret 0Ch
loc_597528:
cmp edx, 2
jne short loc_597550
mov edx, dword ptr [esp + 0Ch]
fild dword ptr [esp + 8]
push edx
push eax
fadd dword ptr ds:[unk_858b8c]
push 03F800000h
push ecx
fstp dword ptr [esp]
push 1
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
ret 0Ch
loc_597550:
cmp edx, 1
jne short loc_597578
mov edx, dword ptr [esp + 0Ch]
fild dword ptr [esp + 8]
push edx
push eax
fadd dword ptr ds:[unk_858b8c]
push ecx
fstp dword ptr [esp]
push 03F800000h
push 1
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
ret 0Ch
loc_597578:
cmp edx, 3
jne short loc_5975b4
mov edx, dword ptr [esp + 0Ch]
fild dword ptr [esp + 8]
push edx
push eax
fadd dword ptr ds:[unk_858b8c]
mov eax, dword ptr [ecx + 014h]
movzx edx, byte ptr [eax + 2]
sub esp, 8
dec edx
mov dword ptr [esp + 01Ch], edx
fstp dword ptr [esp + 4]
fild dword ptr [esp + 01Ch]
fsub dword ptr ds:[fOne]
fstp dword ptr [esp]
push 1
call near ptr _ZN10Interior_c15AddInteriorInfoEiffiP7CEntity
loc_5975b4:
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
