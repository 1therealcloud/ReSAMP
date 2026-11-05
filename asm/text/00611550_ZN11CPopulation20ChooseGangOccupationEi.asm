.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CGangs18ChooseGangPedModelEs:near
public _ZN11CPopulation20ChooseGangOccupationEi
.text segment byte public use32 'CODE'
_ZN11CPopulation20ChooseGangOccupationEi:
jmp near ptr _ZN6CGangs18ChooseGangPedModelEs
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
