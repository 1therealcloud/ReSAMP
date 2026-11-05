.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19FxInterpInfoFloat_c6GetValEPff:near
public _85A830__m8
.text segment byte public use32 'CODE'
_85A830__m8:
mov eax, dword ptr [esp + 4]
sub esp, 040h
push eax
lea edx, [esp + 4]
push edx
add ecx, 8
call near ptr _ZN19FxInterpInfoFloat_c6GetValEPff
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov eax, dword ptr [esp + 058h]
mov ecx, dword ptr [esp + 4]
fstp dword ptr [eax + 058h]
mov edx, dword ptr [esp + 8]
mov dword ptr [eax + 05Ch], ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 060h], edx
mov dword ptr [eax + 064h], ecx
add esp, 040h
ret 018h
db 090h,090h,090h,090h,090h
.text ends
end
