.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z25Get2DEffectAtomicCallbackP8RpAtomicPv:near
public _Z17Get2DEffectAtomicP7RpClump
.text segment byte public use32 'CODE'
_Z17Get2DEffectAtomicP7RpClump:
push ecx
mov ecx, dword ptr [esp + 8]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push offset _Z25Get2DEffectAtomicCallbackP8RpAtomicPv
push ecx
mov dword ptr [esp + 0Ch], 0
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
mov eax, dword ptr [esp + 0Ch]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
