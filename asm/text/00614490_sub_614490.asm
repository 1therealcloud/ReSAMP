.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation16m_LoadedGangCarsE:byte
extern _ZN15CLoadedCarGroup13PickRandomCarEbb:near
public sub_614490
.text segment byte public use32 'CODE'
sub_614490:
mov ecx, dword ptr [esp + 4]
imul ecx, ecx, 02Eh
push 0
push 0
add ecx, offset _ZN11CPopulation16m_LoadedGangCarsE
call near ptr _ZN15CLoadedCarGroup13PickRandomCarEbb
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
