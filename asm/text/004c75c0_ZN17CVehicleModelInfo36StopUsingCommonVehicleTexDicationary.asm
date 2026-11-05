.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z24RwTextureSetFindCallBackPFP9RwTexturePKcE:near
extern gtaSavedTextureFindCallback:byte
public _ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo36StopUsingCommonVehicleTexDicationaryEv:
mov eax, dword ptr ds:[gtaSavedTextureFindCallback]
push eax
call near ptr _Z24RwTextureSetFindCallBackPFP9RwTexturePKcE
add esp, 4
mov dword ptr ds:[gtaSavedTextureFindCallback], 0
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
