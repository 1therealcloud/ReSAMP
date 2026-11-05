.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwTextureReadPKcS0_:near
extern _Z16RwTextureDestroyP9RwTexture:near
public _ZN9CSprite2d10SetTextureEPc
public loc_727288
public loc_72729d
.text segment byte public use32 'CODE'
_ZN9CSprite2d10SetTextureEPc:
push esi
mov esi, ecx
mov eax, dword ptr [esi]
test eax, eax
je short loc_727288
push eax
call near ptr _Z16RwTextureDestroyP9RwTexture
add esp, 4
mov dword ptr [esi], 0
loc_727288:
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_72729d
push 0
push eax
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr [esi], eax
loc_72729d:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
