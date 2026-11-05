.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _sub_404560
.text segment byte public use32 'CODE'
_sub_404560:
mov eax, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
