.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern _ZN8CClothes20GetTextureDependencyEi:near
public _ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i
public loc_5a809c
public loc_5a80af
public loc_5a80c8
.text segment byte public use32 'CODE'
_ZN15CPedClothesDesc18SetTextureAndModelEPKcS1_i:
mov eax, dword ptr [esp + 4]
push ebx
push esi
xor esi, esi
xor ebx, ebx
test eax, eax
push edi
mov edi, ecx
je short loc_5a809c
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
mov esi, eax
loc_5a809c:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_5a80af
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
add esp, 4
mov ebx, eax
loc_5a80af:
mov ecx, dword ptr [esp + 018h]
push ecx
call near ptr _ZN8CClothes20GetTextureDependencyEi
add esp, 4
cmp eax, 0Ah
mov dword ptr [edi + ecx*4 + 028h], esi
je short loc_5a80c8
mov dword ptr [edi + eax*4], ebx
loc_5a80c8:
pop edi
pop esi
pop ebx
ret 0Ch
db 090h,090h
.text ends
end
