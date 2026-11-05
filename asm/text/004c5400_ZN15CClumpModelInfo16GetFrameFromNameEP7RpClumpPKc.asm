.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_:near
extern _ZN15CClumpModelInfo19FindFrameFromNameCBEP7RwFramePv:near
public _ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo16GetFrameFromNameEP7RpClumpPKc:
sub esp, 8
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 0Ch]
db 08Dh,04Ch,024h,00h ; lea ecx, [esp]
push ecx
mov dword ptr [esp + 4], eax
mov eax, dword ptr [edx + 4]
push offset _ZN15CClumpModelInfo19FindFrameFromNameCBEP7RwFramePv
push eax
mov dword ptr [esp + 010h], 0
call near ptr _Z21RwFrameForAllChildrenP7RwFramePFS0_S0_PvES1_
mov eax, dword ptr [esp + 010h]
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
