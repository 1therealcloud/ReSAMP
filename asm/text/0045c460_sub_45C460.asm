.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CReplay23m_VehiclePoolConversionE:byte
public _sub_45C460
.text segment byte public use32 'CODE'
_sub_45C460:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + _ZN7CReplay23m_VehiclePoolConversionE]
ret
db 090h,090h,090h,090h
.text ends
end
