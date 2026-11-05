.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameCreatev:near
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _ZN14CCarFXRenderer23CustomCarPipeClumpSetupEP7RpClump:near
extern _carFrame:byte
public _ZN17CVehicleModelInfo18SetRenderPipelinesEv
public loc_4c8969
.text segment byte public use32 'CODE'
_ZN17CVehicleModelInfo18SetRenderPipelinesEv:
mov eax, dword ptr [ecx + 01Ch]
sub esp, 0Ch
push eax
call near ptr _ZN14CCarFXRenderer23CustomCarPipeClumpSetupEP7RpClump
mov eax, dword ptr ds:[_carFrame]
add esp, 4
test eax, eax
jne short loc_4c8969
db 0C7h,044h,024h,00h,00h,00h,080h,03Fh ; mov dword ptr [esp], 0x3f800000
mov dword ptr [esp + 4], 0
mov dword ptr [esp + 8], 0
call near ptr _Z13RwFrameCreatev
push 0
push 042700000h
lea ecx, [esp + 8]
mov dword ptr ds:[_carFrame], eax
push ecx
add eax, 010h
push eax
call near ptr _Z14RwMatrixRotateP11RwMatrixTagPK5RwV3df15RwOpCombineType
mov edx, dword ptr ds:[_carFrame]
push edx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
mov eax, dword ptr ds:[_carFrame]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
add esp, 018h
loc_4c8969:
add esp, 0Ch
ret
db 090h,090h,090h
.text ends
end
