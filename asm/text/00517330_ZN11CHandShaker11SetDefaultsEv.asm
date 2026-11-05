.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CHandShaker5ResetEv:near
public _ZN11CHandShaker11SetDefaultsEv
.text segment byte public use32 'CODE'
_ZN11CHandShaker11SetDefaultsEv:
sub esp, 0Ch
db 0C7h,044h,024h,00h,0Ah,0D7h,0A3h,03Ch ; mov dword ptr [esp], 0x3ca3d70a
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
lea eax, [ecx + 0Ch]
mov dword ptr [eax], edx
mov dword ptr [esp + 4], 03CA3D70Ah
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 8], 03C23D70Ah
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 8], edx
db 0C7h,044h,024h,00h,017h,0B7h,051h,039h ; mov dword ptr [esp], 0x3951b717
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
lea eax, [ecx + 018h]
mov dword ptr [eax], edx
mov dword ptr [esp + 4], 03951B717h
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 8], 038D1B717h
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 8], edx
db 0C7h,044h,024h,00h,066h,066h,0A6h,03Fh ; mov dword ptr [esp], 0x3fa66666
db 08Bh,054h,024h,00h ; mov edx, dword ptr [esp]
lea eax, [ecx + 030h]
mov dword ptr [eax], edx
mov dword ptr [esp + 4], 03FA66666h
mov edx, dword ptr [esp + 4]
mov dword ptr [eax + 4], edx
mov dword ptr [esp + 8], 03FB33333h
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 8], edx
mov dword ptr [ecx + 084h], 03E99999Ah
mov dword ptr [ecx + 088h], 03F800000h
mov dword ptr [ecx + 08Ch], 014h
mov dword ptr [ecx + 090h], 03A83126Fh
add esp, 0Ch
jmp near ptr _ZN11CHandShaker5ResetEv
.text ends
end
