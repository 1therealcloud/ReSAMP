.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CWaterCannon6RenderEv:near
extern _ZN13CWaterCannons8aCannonsE:byte
public _ZN13CWaterCannons6RenderEv
public loc_729b40
public loc_729b4c
.text segment byte public use32 'CODE'
_ZN13CWaterCannons6RenderEv:
push esi
push edi
mov esi, offset _ZN13CWaterCannons8aCannonsE
mov edi, 3
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_729b40:
cmp dword ptr [esi], 0
je short loc_729b4c
mov ecx, esi
call near ptr _ZN12CWaterCannon6RenderEv
loc_729b4c:
add esi, 03CCh
dec edi
jne short loc_729b40
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
