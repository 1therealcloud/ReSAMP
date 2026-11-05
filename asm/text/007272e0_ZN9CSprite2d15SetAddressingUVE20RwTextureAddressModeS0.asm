.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN9CSprite2d15SetAddressingUVE20RwTextureAddressModeS0_
public loc_72731b
.text segment byte public use32 'CODE'
_ZN9CSprite2d15SetAddressingUVE20RwTextureAddressModeS0_:
mov eax, dword ptr [ecx]
test eax, eax
je short loc_72731b
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [eax + 050h]
shl edx, 8
xor edx, esi
and edx, 0F00h
xor esi, edx
mov dword ptr [eax + 050h], esi
mov eax, dword ptr [ecx]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [eax + 050h]
shl ecx, 0Ch
xor ecx, edx
and ecx, 0F000h
xor edx, ecx
mov dword ptr [eax + 050h], edx
pop esi
ret 8
loc_72731b:
xor eax, eax
ret 8
.text ends
end
