.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern _twoPi:byte
extern fZero:byte
extern unk_858fb8:byte
extern unk_859ab0:byte
public _ZN4CPed17GetLocalDirectionERK9CVector2D
public loc_5def90
public loc_5defa3
public loc_5defc5
.text segment byte public use32 'CODE'
_ZN4CPed17GetLocalDirectionERK9CVector2D:
mov eax, dword ptr [esp + 4]
fld dword ptr [eax]
fchs
fld dword ptr [eax + 4]
fpatan
fsub dword ptr [ecx + 0558h]
fadd dword ptr ds:[unk_859ab0]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_5defa3
jmp short loc_5def90
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_5def90:
fadd dword ptr ds:[_twoPi]
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jnp short loc_5def90
loc_5defa3:
fmul dword ptr ds:[unk_858fb8]
call near ptr __ftol2
cmp eax, 3
jle short loc_5defc5
lea ecx, [eax - 4]
shr ecx, 2
shl ecx, 2
mov edx, 0FFFFFFFCh
sub edx, ecx
add eax, edx
loc_5defc5:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
