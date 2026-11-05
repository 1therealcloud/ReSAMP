.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpHAnimKeyFrameAdd:near
extern _RpHAnimKeyFrameBlend:near
extern _RpHAnimKeyFrameMulRecip:near
extern _RpHAnimKeyFrameStreamGetSize:near
extern _RpHAnimKeyFrameStreamRead:near
extern _RpHAnimKeyFrameStreamWrite:near
extern _RtAnimRegisterInterpolationScheme:near
extern _Z21RpClumpRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE:near
extern _gtaHAnimConstruct:near
extern _gtaHAnimCopy:near
extern _gtaHAnimDestruct:near
extern _gtaHAnimFrameApply:near
extern _gtaHAnimFrameInterpolate:near
extern dwClumpAnimExtOffset:byte
public _Z23RpAnimBlendPluginAttachv
public loc_4d6180
.text segment byte public use32 'CODE'
_Z23RpAnimBlendPluginAttachv:
sub esp, 030h
push offset _gtaHAnimCopy
push offset _gtaHAnimDestruct
push offset _gtaHAnimConstruct
push 0253F2FBh
push 4
call near ptr _Z21RpClumpRegisterPluginijPFPvS_iiES1_PFS_S_PKviiE
add esp, 014h
test eax, eax
mov dword ptr ds:[dwClumpAnimExtOffset], eax
jge short loc_4d6180
xor eax, eax
add esp, 030h
ret
loc_4d6180:
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
mov dword ptr [esp + 4], 0253F2FBh
mov dword ptr [esp + 8], 01Ch
mov dword ptr [esp + 0Ch], 024h
mov dword ptr [esp + 010h], offset _gtaHAnimFrameApply
mov dword ptr [esp + 014h], offset _RpHAnimKeyFrameBlend
mov dword ptr [esp + 018h], offset _gtaHAnimFrameInterpolate
mov dword ptr [esp + 01Ch], offset _RpHAnimKeyFrameAdd
mov dword ptr [esp + 020h], offset _RpHAnimKeyFrameMulRecip
mov dword ptr [esp + 024h], offset _RpHAnimKeyFrameStreamRead
mov dword ptr [esp + 028h], offset _RpHAnimKeyFrameStreamWrite
mov dword ptr [esp + 02Ch], offset _RpHAnimKeyFrameStreamGetSize
mov dword ptr [esp + 030h], 0
call near ptr _RtAnimRegisterInterpolationScheme
add esp, 4
mov eax, 1
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
