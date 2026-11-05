.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntity28AttachMissionAudioToPhysicalEhP9CPhysical:near
public _ZN12CAudioEngine23AttachMissionAudioToPedEhP4CPed
.text segment byte public use32 'CODE'
_ZN12CAudioEngine23AttachMissionAudioToPedEhP4CPed:
add ecx, 02A0h
jmp near ptr _ZN20CAEScriptAudioEntity28AttachMissionAudioToPhysicalEhP9CPhysical
db 090h,090h,090h,090h,090h
.text ends
end
