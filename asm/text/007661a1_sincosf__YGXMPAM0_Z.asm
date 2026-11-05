.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?sincosf@@YGXMPAM0@Z
.text segment byte public use32 'CODE'
?sincosf@@YGXMPAM0@Z:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [esp + 4]
fsincos
fstp dword ptr [edx]
fstp dword ptr [eax]
ret 0Ch
.text ends
end
