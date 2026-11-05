.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CExplosion18ClearAllExplosionsEv:near
public _ZN10CExplosion10InitialiseEv
.text segment byte public use32 'CODE'
_ZN10CExplosion10InitialiseEv:
jmp near ptr _ZN10CExplosion18ClearAllExplosionsEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
