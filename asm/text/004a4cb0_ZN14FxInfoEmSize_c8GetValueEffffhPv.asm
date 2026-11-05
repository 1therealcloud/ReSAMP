.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16FxInterpInfo32_c6GetValEPff:near
public _ZN14FxInfoEmSize_c8GetValueEffffhPv
.text segment byte public use32 'CODE'
_ZN14FxInfoEmSize_c8GetValueEffffhPv:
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
fstp dword ptr [eax + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 8], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 018h], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 010h], ecx
mov dword ptr [eax + 01Ch], edx
add esp, 040h
ret 018h
.text ends
end
