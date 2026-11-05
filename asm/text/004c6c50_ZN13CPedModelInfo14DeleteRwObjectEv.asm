.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CClumpModelInfo14DeleteRwObjectEv:near
extern _ZN9CColModelD2Ev:near
extern _ZN9CColModeldlEPv:near
public _ZN13CPedModelInfo14DeleteRwObjectEv
public loc_4c6c70
.text segment byte public use32 'CODE'
_ZN13CPedModelInfo14DeleteRwObjectEv:
push esi
push edi
mov esi, ecx
call near ptr _ZN15CClumpModelInfo14DeleteRwObjectEv
mov edi, dword ptr [esi + 034h]
test edi, edi
je short loc_4c6c70
mov ecx, edi
call near ptr _ZN9CColModelD2Ev
push edi
call near ptr _ZN9CColModeldlEPv
add esp, 4
loc_4c6c70:
pop edi
mov dword ptr [esi + 034h], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
