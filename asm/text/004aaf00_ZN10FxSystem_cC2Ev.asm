.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10ListItem_cC2Ev:near
extern _ZTV18CAEFireAudioEntity:byte
public _ZN10FxSystem_cC2Ev
.text segment byte public use32 'CODE'
_ZN10FxSystem_cC2Ev:
push esi
mov esi, ecx
call near ptr _ZN10ListItem_cC2Ev
xor eax, eax
mov dword ptr [esi + 08Ch], eax
mov dword ptr [esi + 0100h], eax
mov dword ptr [esi + 07Ch], offset _ZTV18CAEFireAudioEntity
mov dword ptr [esi + 8], eax
mov dword ptr [esi + 074h], eax
and byte ptr [esi + 062h], 0DFh
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
