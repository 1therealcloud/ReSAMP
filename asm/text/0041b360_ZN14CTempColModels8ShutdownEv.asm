.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTempColModels15ms_colModelBBoxE:byte
extern _ZN14CTempColModels15ms_colModelPed1E:byte
extern _ZN14CTempColModels17ms_colModelWeaponE:byte
extern _ZN9CColModel22RemoveCollisionVolumesEv:near
extern _cutsceneObjColModels:byte
extern colModel:byte
extern unk_968e20:byte
extern unk_968e80:byte
extern unk_968eb0:byte
extern unk_968ee0:byte
extern unk_968f10:byte
extern unk_968f40:byte
extern unk_968f70:byte
extern unk_968fa0:byte
public _ZN14CTempColModels8ShutdownEv
public loc_41b3e4
.text segment byte public use32 'CODE'
_ZN14CTempColModels8ShutdownEv:
push esi
push edi
mov ecx, offset _ZN14CTempColModels15ms_colModelBBoxE
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset _ZN14CTempColModels15ms_colModelPed1E
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset unk_968e20
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset colModel
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset unk_968e80
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset unk_968eb0
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset unk_968ee0
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset unk_968f10
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset unk_968f40
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset unk_968f70
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset unk_968fa0
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov ecx, offset _ZN14CTempColModels17ms_colModelWeaponE
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
mov esi, offset _cutsceneObjColModels
mov edi, 014h
loc_41b3e4:
mov ecx, esi
call near ptr _ZN9CColModel22RemoveCollisionVolumesEv
add esi, 030h
dec edi
jne short loc_41b3e4
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
