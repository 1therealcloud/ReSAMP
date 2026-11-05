.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CWaterCannon19Update_OncePerFrameEs:near
extern _ZN13CWaterCannons8aCannonsE:byte
extern _ZN25CAEWaterCannonAudioEntity7ServiceEv:near
public _ZN13CWaterCannons6UpdateEv
public loc_72a3d0
public loc_72a3e8
.text segment byte public use32 'CODE'
_ZN13CWaterCannons6UpdateEv:
push esi
push edi
xor edi, edi
mov esi, offset _ZN13CWaterCannons8aCannonsE
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_72a3d0:
lea ecx, [esi + 032Ch]
call near ptr _ZN25CAEWaterCannonAudioEntity7ServiceEv
cmp dword ptr [esi], 0
je short loc_72a3e8
push edi
mov ecx, esi
call near ptr _ZN12CWaterCannon19Update_OncePerFrameEs
loc_72a3e8:
inc edi
add esi, 03CCh
cmp di, 3
jl short loc_72a3d0
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
