.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZdlPv:near
public _ZN15CClumpModelInfo20ConvertAnimFileIndexEv
public loc_4c5274
.text segment byte public use32 'CODE'
_ZN15CClumpModelInfo20ConvertAnimFileIndexEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 020h]
cmp eax, -1
je short loc_4c5274
push edi
push eax
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov edi, eax
mov eax, dword ptr [esi + 020h]
push eax
call near ptr _ZdlPv
add esp, 8
mov dword ptr [esi + 020h], edi
pop edi
loc_4c5274:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
