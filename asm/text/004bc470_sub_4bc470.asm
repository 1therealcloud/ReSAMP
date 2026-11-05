.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_4bc470
public loc_4bc499
.text segment byte public use32 'CODE'
sub_4bc470:
fld dword ptr [esp + 4]
fcomp dword ptr [ecx + 018h]
fnstsw ax
test ah, 044h
jnp short loc_4bc499
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 018h], eax
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 028h], edx
mov dword ptr [ecx + 02Ch], 0
mov byte ptr [ecx + 030h], 1
loc_4bc499:
ret 4
db 090h,090h,090h,090h
.text ends
end
