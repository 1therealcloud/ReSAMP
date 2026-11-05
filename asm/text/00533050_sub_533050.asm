.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _floor:near
extern unk_858b34:byte
extern unk_858b38:byte
extern unk_858b8c:byte
public _sub_533050
public loc_533138
.text segment byte public use32 'CODE'
_sub_533050:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
sub esp, 014h
mov eax, dword ptr [ecx]
push esi
lea edx, [esp + 8]
push edx
call dword ptr [eax + 024h]
fld dword ptr [esp + 8]
fmul dword ptr ds:[unk_858b38]
sub esp, 8
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
fstp st(0)
fld dword ptr [esp + 01Ch]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
fstp st(0)
fld dword ptr [esp + 018h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
fstp st(0)
fld dword ptr [esp + 014h]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
fstp st(0)
fld dword ptr [esp + 018h]
fadd dword ptr [esp + 010h]
fmul dword ptr ds:[unk_858b8c]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
call near ptr __ftol2
fld dword ptr [esp + 014h]
fadd dword ptr [esp + 01Ch]
mov esi, eax
fmul dword ptr ds:[unk_858b8c]
fmul dword ptr ds:[unk_858b38]
fadd dword ptr ds:[unk_858b34]
fstp qword ptr [esp]
call near ptr _floor
add esp, 8
call near ptr __ftol2
cmp dword ptr [ebp + 8], esi
jne short loc_533138
cmp dword ptr [ebp + 0Ch], eax
jne short loc_533138
mov eax, 1
pop esi
mov esp, ebp
pop ebp
ret 8
loc_533138:
xor eax, eax
pop esi
mov esp, ebp
pop ebp
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
