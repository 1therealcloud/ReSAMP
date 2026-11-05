.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z24RwTextureGetFindCallBackv:near
extern _Z24RwTextureSetFindCallBackPFP9RwTexturePKcE:near
extern _ZN17CVehicleModelInfo13FindTextureCBEPKc:near
extern gtaSavedTextureFindCallback:byte
public _ZN17CVehicleModelInfo30UseCommonVehicleTexDicationaryEv
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo30UseCommonVehicleTexDicationaryEv:
call near ptr _Z24RwTextureGetFindCallBackv
push offset _ZN17CVehicleModelInfo13FindTextureCBEPKc
mov dword ptr ds:[gtaSavedTextureFindCallback], eax
call near ptr _Z24RwTextureSetFindCallBackPFP9RwTexturePKcE
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
