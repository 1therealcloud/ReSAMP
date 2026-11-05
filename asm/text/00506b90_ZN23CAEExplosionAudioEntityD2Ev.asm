.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESoundD2Ev:near
extern _ZTV14CAEAudioEntity:byte
public _ZN23CAEExplosionAudioEntityD2Ev
.text segment byte public use32 'CODE'
_ZN23CAEExplosionAudioEntityD2Ev:
mov dword ptr [ecx], offset _ZTV14CAEAudioEntity
add ecx, 8
jmp near ptr _ZN8CAESoundD2Ev
db 090h,090h
.text ends
end
