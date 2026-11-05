.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CBaseModelInfo4InitEv:near
public _ZN15CClumpModelInfo4InitEv
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo4InitEv:
push esi
mov esi, ecx
call near ptr _ZN14CBaseModelInfo4InitEv
mov dword ptr [esi + 020h], 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
