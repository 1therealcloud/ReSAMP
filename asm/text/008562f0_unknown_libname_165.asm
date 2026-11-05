.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AEAudioHardware:byte
extern dummy_4D83A0:near
public unknown_libname_165
.text segment byte public use32 'CODE'
unknown_libname_165:
mov ecx, offset AEAudioHardware
jmp near ptr dummy_4D83A0
db 090h,090h,090h,090h,090h,090h
.text ends
end
