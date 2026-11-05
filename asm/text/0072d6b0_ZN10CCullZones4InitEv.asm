.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCullZones19CurrentFlags_CameraE:byte
extern _ZN10CCullZones19CurrentFlags_PlayerE:byte
extern _cullZoneCount2:byte
public _ZN10CCullZones4InitEv
.text segment byte public use32 'CODE'
_ZN10CCullZones4InitEv:
xor eax, eax
mov dword ptr ds:[_cullZoneCount2], eax
mov dword ptr ds:[_ZN10CCullZones19CurrentFlags_PlayerE], eax
mov dword ptr ds:[_ZN10CCullZones19CurrentFlags_CameraE], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
