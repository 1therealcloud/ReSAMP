.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CAEWaveDecoderD2Ev:near
extern _ZdlPv:near
public _ZN14CAEWaveDecoderD0Ev
public loc_503448
.text segment byte public use32 'CODE'
_ZN14CAEWaveDecoderD0Ev:
push esi
mov esi, ecx
call near ptr _ZN14CAEWaveDecoderD2Ev
test byte ptr [esp + 8], 1
je short loc_503448
push esi
call near ptr _ZdlPv
add esp, 4
loc_503448:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
