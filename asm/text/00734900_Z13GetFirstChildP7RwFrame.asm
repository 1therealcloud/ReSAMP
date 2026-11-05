.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21GetFirstFrameCallbackP7RwFramePv:near
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
public _Z13GetFirstChildP7RwFrame
.text segment byte public use32 'CODE'
_Z13GetFirstChildP7RwFrame:
push ecx
mov ecx, dword ptr [esp + 8]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push offset _Z21GetFirstFrameCallbackP7RwFramePv
push ecx
mov dword ptr [esp + 0Ch], 0
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov eax, dword ptr [esp + 0Ch]
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
