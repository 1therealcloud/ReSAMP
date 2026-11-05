.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CExplosion22m_ExplosionAudioEntityE:byte
extern _ZN23CAEExplosionAudioEntityC2Ev:near
extern _atexit:near
extern unknown_libname_211:near
public sub_8559e0
.text segment byte public use32 'CODE'
sub_8559e0:
mov ecx, offset _ZN10CExplosion22m_ExplosionAudioEntityE
call near ptr _ZN23CAEExplosionAudioEntityC2Ev
push offset unknown_libname_211
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
