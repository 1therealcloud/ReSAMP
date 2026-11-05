.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c4ExitEv:near
extern _ZN4Fx_c17ExitEntitySystemsEv:near
extern _ZN4Fx_c17ExitStaticSystemsEv:near
extern g_fxMan:byte
public _ZN4Fx_c4ExitEv
.text segment byte public use32 'CODE'
_ZN4Fx_c4ExitEv:
push esi
mov esi, ecx
call near ptr _ZN4Fx_c17ExitEntitySystemsEv
mov ecx, esi
call near ptr _ZN4Fx_c17ExitStaticSystemsEv
mov ecx, offset g_fxMan
pop esi
jmp near ptr _ZN11FxManager_c4ExitEv
db 090h,090h,090h,090h,090h,090h
.text ends
end
