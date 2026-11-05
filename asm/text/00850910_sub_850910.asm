.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRGBAC2Ehhhh:near
extern _ZN9CPlantMgr14m_AmbientColorE:byte
extern _atexit:near
extern nullsub_131:near
public sub_850910
.text segment byte public use32 'CODE'
sub_850910:
push 0FFh
push 0FFh
push 0FFh
push 0FFh
mov ecx, offset _ZN9CPlantMgr14m_AmbientColorE
call near ptr _ZN5CRGBAC2Ehhhh
push offset nullsub_131
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
