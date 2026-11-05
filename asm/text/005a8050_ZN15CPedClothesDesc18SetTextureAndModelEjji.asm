.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CClothes20GetTextureDependencyEi:near
public _ZN15CPedClothesDesc18SetTextureAndModelEjji
public loc_5a8073
.text segment byte public use32 'CODE'
_ZN15CPedClothesDesc18SetTextureAndModelEjji:
mov edx, dword ptr [esp + 0Ch]
push esi
push edx
call near ptr _ZN8CClothes20GetTextureDependencyEi
mov esi, dword ptr [esp + 0Ch]
add esp, 4
cmp eax, 0Ah
mov dword ptr [ecx + edx*4 + 028h], esi
pop esi
je short loc_5a8073
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + eax*4], edx
loc_5a8073:
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
