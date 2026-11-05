.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__ClientToScreen@8:byte
extern __imp__SetCursorPos@8:byte
extern fZero:byte
extern unk_858b8c:byte
extern unk_c17044:byte
extern unk_c17048:byte
extern unk_c17054:byte
public _ZN12CMenuManager18CentreMousePointerEv
public loc_57c5d6
.text segment byte public use32 'CODE'
_ZN12CMenuManager18CentreMousePointerEv:
sub esp, 010h
fild dword ptr ds:[unk_c17044]
fmul dword ptr ds:[unk_858b8c]
fild dword ptr ds:[unk_c17048]
fmul dword ptr ds:[unk_858b8c]
fstp dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp near ptr loc_57c5d6
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_57c5d6
mov eax, dword ptr ds:[unk_c17044]
mov ecx, dword ptr ds:[unk_c17054]
cdq
sub eax, edx
sar eax, 1
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
mov eax, dword ptr ds:[unk_c17048]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 4], eax
mov edx, dword ptr [ecx]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push edx
call dword ptr ds:[__imp__ClientToScreen@8]
mov eax, dword ptr [esp + 4]
db 08Bh,04Ch,024h,00h ; mov ecx, dword ptr [esp]
push eax
push ecx
call dword ptr ds:[__imp__SetCursorPos@8]
mov eax, dword ptr ds:[unk_c17044]
cdq
sub eax, edx
sar eax, 1
mov dword ptr [esp + 8], eax
mov eax, dword ptr ds:[unk_c17048]
fild dword ptr [esp + 8]
cdq
sub eax, edx
mov edx, dword ptr ds:[unk_c17054]
sar eax, 1
mov dword ptr [esp + 0Ch], eax
fstp dword ptr [edx + 0Ch]
mov eax, dword ptr ds:[unk_c17054]
fild dword ptr [esp + 0Ch]
fstp dword ptr [eax + 010h]
loc_57c5d6:
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
