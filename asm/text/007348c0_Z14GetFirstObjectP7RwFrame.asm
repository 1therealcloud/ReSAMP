.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_:near
extern _Z22GetFirstObjectCallbackP8RwObjectPv:near
public _Z14GetFirstObjectP7RwFrame
.text segment byte public use32 'CODE'
_Z14GetFirstObjectP7RwFrame:
push ecx
mov ecx, dword ptr [esp + 8]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push offset _Z22GetFirstObjectCallbackP8RwObjectPv
push ecx
mov dword ptr [esp + 0Ch], 0
call near ptr _Z20RwFrameForAllObjectsP7RwFramePFP8RwObjectS2_PvES3_
mov eax, dword ptr [esp + 0Ch]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
