.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CHud14m_pVehicleNameE:byte
public _ZN4CHud14SetVehicleNameEPc
.text segment byte public use32 'CODE'
_ZN4CHud14SetVehicleNameEPc:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN4CHud14m_pVehicleNameE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
