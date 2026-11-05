.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CWaterCannon4InitEv:near
extern _ZN13CWaterCannons8aCannonsE:byte
public _ZN13CWaterCannons4InitEv
public loc_728c90
.text segment byte public use32 'CODE'
_ZN13CWaterCannons4InitEv:
push esi
push edi
mov esi, offset _ZN13CWaterCannons8aCannonsE
mov edi, 3
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_728c90:
mov ecx, esi
call near ptr _ZN12CWaterCannon4InitEv
add esi, 03CCh
dec edi
jne short loc_728c90
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
