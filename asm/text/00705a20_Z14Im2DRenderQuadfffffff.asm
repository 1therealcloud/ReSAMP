.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _im2DRenderPrimitive:near
extern fOne:byte
public _Z14Im2DRenderQuadfffffff
.text segment byte public use32 'CODE'
_Z14Im2DRenderQuadfffffff:
sub esp, 070h
mov ecx, dword ptr [esp + 078h]
fld dword ptr [esp + 08Ch]
mov edx, dword ptr [esp + 084h]
fadd dword ptr ds:[fOne]
mov eax, dword ptr [esp + 074h]
mov dword ptr [esp + 4], ecx
mov ecx, dword ptr [esp + 088h]
fst dword ptr [esp + 034h]
mov dword ptr [esp + 8], edx
fst dword ptr [esp + 04Ch]
mov edx, dword ptr [esp + 08Ch]
fst dword ptr [esp + 068h]
mov dword ptr [esp + 0Ch], ecx
fstp dword ptr [esp + 06Ch]
mov ecx, edx
mov dword ptr [esp + 018h], ecx
mov ecx, dword ptr [esp + 080h]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esp + 074h]
mov dword ptr [esp + 020h], ecx
mov ecx, dword ptr [esp + 088h]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [esp + 084h]
mov dword ptr [esp + 028h], ecx
mov ecx, dword ptr [esp + 07Ch]
mov dword ptr [esp + 024h], edx
mov edx, dword ptr [esp + 08Ch]
mov dword ptr [esp + 038h], ecx
mov ecx, dword ptr [esp + 084h]
mov dword ptr [esp + 030h], edx
mov edx, dword ptr [esp + 078h]
mov dword ptr [esp + 040h], ecx
mov ecx, dword ptr [esp + 08Ch]
mov dword ptr [esp + 03Ch], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [esp + 050h], ecx
mov ecx, dword ptr [esp + 080h]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
or eax, 0FFFFFFFFh
mov dword ptr [esp + 044h], edx
mov edx, dword ptr [esp + 07Ch]
mov dword ptr [esp + 058h], ecx
push 4
lea ecx, [esp + 4]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 030h], eax
mov dword ptr [esp + 04Ch], eax
mov dword ptr [esp + 058h], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [esp + 068h], eax
mov eax, dword ptr [esp + 08Ch]
push ecx
push 4
mov dword ptr [esp + 068h], edx
mov dword ptr [esp + 06Ch], eax
call near ptr _im2DRenderPrimitive
mov eax, 1
add esp, 07Ch
ret
db 090h
.text ends
end
