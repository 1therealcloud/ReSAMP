.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxEmitter_c15CreateParticlesEff:near
public _ZN11FxEmitter_c6UpdateEff
public loc_4a4475
.text segment byte public use32 'CODE'
_ZN11FxEmitter_c6UpdateEff:
mov al, byte ptr [ecx + 0Ch]
test al, al
je short loc_4a4475
mov eax, dword ptr [ecx + 8]
test byte ptr [eax + 062h], 8
jne short loc_4a4475
jmp near ptr _ZN11FxEmitter_c15CreateParticlesEff
loc_4a4475:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
