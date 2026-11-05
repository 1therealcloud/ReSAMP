.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN11FxManager_c11SetWindDataEP5RwV3dPf
.text segment byte public use32 'CODE'
_ZN11FxManager_c11SetWindDataEP5RwV3dPf:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 02Ch], eax
mov dword ptr [ecx + 030h], edx
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
