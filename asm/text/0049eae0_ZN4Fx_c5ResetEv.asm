.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11FxManager_c19DestroyAllFxSystemsEv:near
extern _ZN4Fx_c17InitStaticSystemsEv:near
extern g_fxMan:byte
public _ZN4Fx_c5ResetEv
.text segment byte public use32 'CODE'
_ZN4Fx_c5ResetEv:
push esi
mov esi, ecx
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c19DestroyAllFxSystemsEv
mov ecx, esi
pop esi
jmp near ptr _ZN4Fx_c17InitStaticSystemsEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
