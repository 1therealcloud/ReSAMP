.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo21ms_vehicleColourTableE:byte
public _sub_447090
.text segment byte public use32 'CODE'
_sub_447090:
mov eax, dword ptr [esp + 4]
lea eax, [eax*4 + _ZN17CVehicleModelInfo21ms_vehicleColourTableE]
ret
db 090h,090h,090h,090h
.text ends
end
