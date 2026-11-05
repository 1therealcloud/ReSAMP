.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CMBlur16MotionBlurRenderEP8RwCamerajjjjij:near
public _ZN7CCamera16RenderMotionBlurEv
public loc_50b92d
.text segment byte public use32 'CODE'
_ZN7CCamera16RenderMotionBlurEv:
mov eax, dword ptr [ecx + 090h]
test eax, eax
je short loc_50b92d
mov edx, dword ptr [ecx + 0A4h]
push edx
mov edx, dword ptr [ecx + 084h]
push eax
mov eax, dword ptr [ecx + 0A0h]
push eax
mov eax, dword ptr [ecx + 088h]
push edx
mov edx, dword ptr [ecx + 08Ch]
push eax
mov eax, dword ptr [ecx + 0954h]
push edx
push eax
call near ptr _ZN6CMBlur16MotionBlurRenderEP8RwCamerajjjjij
add esp, 01Ch
loc_50b92d:
ret
db 090h,090h
.text ends
end
