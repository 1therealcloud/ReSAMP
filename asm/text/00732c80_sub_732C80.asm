.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwFrameGetLTMP7RwFrame:near
extern _ZN18CVisibilityPlugins14ms_pCameraPosnE:byte
public _sub_732C80
.text segment byte public use32 'CODE'
_sub_732C80:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _Z13RwFrameGetLTMP7RwFrame
fld dword ptr [eax + 030h]
mov ecx, dword ptr ds:[_ZN18CVisibilityPlugins14ms_pCameraPosnE]
fsub dword ptr [ecx]
add eax, 030h
fld dword ptr [eax + 4]
add esp, 4
fsub dword ptr [ecx + 4]
fld dword ptr [eax + 8]
fsub dword ptr [ecx + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fstp st(3)
fstp st(0)
fstp st(0)
ret
db 090h,090h
.text ends
end
