.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation13m_LoadedBoatsE:byte
extern sub_611e90:near
public _sub_421970
.text segment byte public use32 'CODE'
_sub_421970:
push 1
mov ecx, offset _ZN11CPopulation13m_LoadedBoatsE
call near ptr sub_611e90
ret
db 090h,090h,090h
.text ends
end
