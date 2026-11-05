.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CMBlur14MotionBlurOpenEP8RwCamera:near
extern _ZN7CMatrix6AttachEP11RwMatrixTagb:near
public _ZN7CCamera11SetRwCameraEP8RwCamera
.text segment byte public use32 'CODE'
_ZN7CCamera11SetRwCameraEP8RwCamera:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
mov dword ptr [esi + 0954h], eax
push 0
add eax, 020h
push eax
lea ecx, [esi + 0A04h]
call near ptr _ZN7CMatrix6AttachEP11RwMatrixTagb
mov eax, dword ptr [esi + 0954h]
push eax
call near ptr _ZN6CMBlur14MotionBlurOpenEP8RwCamera
add esp, 4
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
