.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN23CCustomBuildingRenderer26UpdateDayNightBalanceParamEv:near
extern sub_5d6830:near
public _ZN23CCustomBuildingRenderer6UpdateEv
.text segment byte public use32 'CODE'
_ZN23CCustomBuildingRenderer6UpdateEv:
call near ptr _ZN23CCustomBuildingRenderer26UpdateDayNightBalanceParamEv
push 0
call near ptr sub_5d6830
pop ecx
ret
db 090h,090h
.text ends
end
