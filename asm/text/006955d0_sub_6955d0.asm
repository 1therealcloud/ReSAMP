.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
public sub_6955d0
public loc_6955f9
.text segment byte public use32 'CODE'
sub_6955d0:
fld dword ptr [esp + 4]
fcomp dword ptr [ecx + 018h]
fnstsw ax
test ah, 044h
jnp short loc_6955f9
mov eax, dword ptr [esp + 4]
mov dword ptr [ecx + 018h], eax
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
mov dword ptr [ecx + 028h], edx
mov dword ptr [ecx + 02Ch], 0
mov byte ptr [ecx + 030h], 1
loc_6955f9:
ret 4
db 090h,090h,090h,090h
.text ends
end
