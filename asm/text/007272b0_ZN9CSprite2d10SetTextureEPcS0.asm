.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwTextureReadPKcS0_:near
public _ZN9CSprite2d10SetTextureEPcS0_
public loc_7272cf
.text segment byte public use32 'CODE'
_ZN9CSprite2d10SetTextureEPcS0_:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
test ecx, ecx
je short loc_7272cf
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short loc_7272cf
push eax
push ecx
call near ptr _Z13RwTextureReadPKcS0_
add esp, 8
mov dword ptr [esi], eax
loc_7272cf:
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
