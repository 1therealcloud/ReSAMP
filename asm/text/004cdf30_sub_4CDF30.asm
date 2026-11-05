.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
extern unk_aae948:byte
public _sub_4CDF30
.text segment byte public use32 'CODE'
_sub_4CDF30:
mov eax, dword ptr [esp + 4]
push 0
push eax
mov dword ptr ds:[unk_aae948], 0
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
