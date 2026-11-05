.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCheat12VehicleCheatEi:near
public _ZN6CCheat16TrashmasterCheatEv
.text segment byte public use32 'CODE'
_ZN6CCheat16TrashmasterCheatEv:
push 0198h
call near ptr _ZN6CCheat12VehicleCheatEi
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
