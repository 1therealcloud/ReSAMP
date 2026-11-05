.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16FxInterpInfo32_c6GetValEPff:near
public _ZN13FxInfoEmDir_c8GetValueEffffhPv
.text segment byte public use32 'CODE'
_ZN13FxInfoEmDir_c8GetValueEffffhPv:
mov eax, dword ptr [esp + 4]
sub esp, 040h
push eax
lea edx, [esp + 4]
push edx
add ecx, 8
call near ptr _ZN16FxInterpInfo32_c6GetValEPff
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 4]
fstp dword ptr [eax + 028h]
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 02Ch], ecx
mov dword ptr [eax + 030h], edx
add esp, 040h
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
