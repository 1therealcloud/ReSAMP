.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CVehicleModelInfo16ms_pRemapTextureE:byte
public _sub_59F0B0
.text segment byte public use32 'CODE'
_sub_59F0B0:
mov eax, dword ptr [esp + 4]
mov dword ptr ds:[_ZN17CVehicleModelInfo16ms_pRemapTextureE], eax
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
