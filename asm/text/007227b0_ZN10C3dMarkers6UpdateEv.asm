.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
extern _ZN10C3dMarkers14m_angleDiamondE:byte
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK7CMatrix8UpdateRWEv:near
extern unk_858c80:byte
extern unk_c7dda0:byte
extern unk_c7f1a0:byte
public _ZN10C3dMarkers6UpdateEv
public loc_7227d0
public loc_7227f1
.text segment byte public use32 'CODE'
_ZN10C3dMarkers6UpdateEv:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push esi
fmul dword ptr ds:[unk_858c80]
mov esi, offset unk_c7dda0
fadd dword ptr ds:[_ZN10C3dMarkers14m_angleDiamondE]
fstp dword ptr ds:[_ZN10C3dMarkers14m_angleDiamondE]
mov edi, edi
loc_7227d0:
mov al, byte ptr [esi + 0Ah]
test al, al
je short loc_7227f1
lea ecx, [esi - 048h]
call near ptr _ZNK7CMatrix8UpdateRWEv
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 4]
push ecx
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
mov byte ptr [esi + 0Bh], 1
loc_7227f1:
add esi, 0A0h
cmp esi, offset unk_c7f1a0
jl short loc_7227d0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
