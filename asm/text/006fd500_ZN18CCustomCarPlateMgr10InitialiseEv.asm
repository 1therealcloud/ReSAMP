.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z12RwRasterLockP8RwRasterhi:near
extern _Z13RwTextureReadPKcS0_:near
extern _ZN9CTxdStore11FindTxdSlotEPKc:near
extern _ZN9CTxdStore13PopCurrentTxdEv:near
extern _ZN9CTxdStore13SetCurrentTxdEiPKc:near
extern _ZN9CTxdStore14PushCurrentTxdEv:near
extern _rasterPlatecharset:byte
extern _texPlateback1:byte
extern _texPlateback2:byte
extern _texPlateback3:byte
extern _texPlatecharset:byte
extern aPlateback1:byte
extern aPlateback2:byte
extern aPlateback3:byte
extern aPlatecharset:byte
extern aVehicle:byte
public _ZN18CCustomCarPlateMgr10InitialiseEv
.text segment byte public use32 'CODE'
_ZN18CCustomCarPlateMgr10InitialiseEv:
push ebx
push esi
push offset aVehicle
call near ptr _ZN9CTxdStore11FindTxdSlotEPKc
mov esi, eax
call near ptr _ZN9CTxdStore14PushCurrentTxdEv
push esi
call near ptr _ZN9CTxdStore13SetCurrentTxdEiPKc
push 0
push offset aPlatecharset
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 1
mov bl, 033h
push 0
mov byte ptr [eax + 051h], bl
push offset aPlateback1
mov dword ptr ds:[_texPlatecharset], eax
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
push 0
mov byte ptr [eax + 051h], bl
push offset aPlateback2
mov dword ptr ds:[_texPlateback1], eax
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
push 0
mov byte ptr [eax + 051h], bl
push offset aPlateback3
mov dword ptr ds:[_texPlateback2], eax
call near ptr _Z13RwTextureReadPKcS0_
mov byte ptr [eax + 050h], 2
mov byte ptr [eax + 051h], bl
mov dword ptr ds:[_texPlateback3], eax
call near ptr _ZN9CTxdStore13PopCurrentTxdEv
mov eax, dword ptr ds:[_texPlatecharset]
mov eax, dword ptr [eax]
push 2
push 0
push eax
call near ptr _Z12RwRasterLockP8RwRasterhi
add esp, 034h
test eax, eax
pop esi
mov dword ptr ds:[_rasterPlatecharset], eax
setne al
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
