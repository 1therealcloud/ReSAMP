.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CShadowCamera17DrawOutlineBorderERK6RwRGBA:near
public _ZN15CRealTimeShadow23DrawBorderAroundTextureERK6RwRGBA
public loc_705a0f
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadow23DrawBorderAroundTextureERK6RwRGBA:
mov al, byte ptr [ecx + 010h]
test al, al
je short loc_705a0f
add ecx, 014h
jmp near ptr _ZN13CShadowCamera17DrawOutlineBorderERK6RwRGBA
loc_705a0f:
add ecx, 8
jmp near ptr _ZN13CShadowCamera17DrawOutlineBorderERK6RwRGBA
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
