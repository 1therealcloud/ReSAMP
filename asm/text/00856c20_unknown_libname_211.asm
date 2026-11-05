.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CExplosion22m_ExplosionAudioEntityE:byte
extern _ZN23CAEExplosionAudioEntityD2Ev:near
public unknown_libname_211
.text segment byte public use32 'CODE'
unknown_libname_211:
mov ecx, offset _ZN10CExplosion22m_ExplosionAudioEntityE
jmp near ptr _ZN23CAEExplosionAudioEntityD2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
