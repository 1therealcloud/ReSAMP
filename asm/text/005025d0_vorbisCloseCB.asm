.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_4DC2A0:near
public _vorbisCloseCB
public loc_5025dc
.text segment byte public use32 'CODE'
_vorbisCloseCB:
mov ecx, dword ptr [esp + 4]
test ecx, ecx
jne short loc_5025dc
or eax, 0FFFFFFFFh
ret
loc_5025dc:
jmp near ptr dummy_4DC2A0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
