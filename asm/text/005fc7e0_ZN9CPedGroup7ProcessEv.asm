.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CPedGroupMembership7ProcessEv:near
extern _ZN21CPedGroupIntelligence7ProcessEv:near
public _ZN9CPedGroup7ProcessEv
.text segment byte public use32 'CODE'
_ZN9CPedGroup7ProcessEv:
push esi
mov esi, ecx
lea ecx, [esi + 8]
call near ptr _ZN19CPedGroupMembership7ProcessEv
lea ecx, [esi + 030h]
pop esi
jmp near ptr _ZN21CPedGroupIntelligence7ProcessEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
