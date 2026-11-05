.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwFrameListDeinitialize:near
extern dummy_72E360:near
extern frameList:byte
extern unk_c87af8:byte
extern unk_c87b00:byte
public sub_72e700
.text segment byte public use32 'CODE'
sub_72e700:
push esi
mov esi, offset unk_c87b00
call near ptr dummy_72E360
push offset frameList
call near ptr __rwFrameListDeinitialize
add esp, 4
mov dword ptr ds:[unk_c87af8], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
