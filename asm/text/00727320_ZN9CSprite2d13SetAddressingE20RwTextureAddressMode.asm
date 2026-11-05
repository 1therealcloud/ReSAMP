.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CSprite2d13SetAddressingE20RwTextureAddressMode
public loc_72734b
.text segment byte public use32 'CODE'
_ZN9CSprite2d13SetAddressingE20RwTextureAddressMode:
mov edx, dword ptr [ecx]
test edx, edx
je short loc_72734b
mov eax, dword ptr [esp + 4]
and eax, 0Fh
push esi
mov esi, eax
shl esi, 4
or esi, eax
mov eax, dword ptr [edx + 050h]
shl esi, 8
and eax, 0FFFF00FFh
or esi, eax
mov dword ptr [edx + 050h], esi
mov eax, dword ptr [ecx]
pop esi
ret 4
loc_72734b:
xor eax, eax
ret 4
.text ends
end
