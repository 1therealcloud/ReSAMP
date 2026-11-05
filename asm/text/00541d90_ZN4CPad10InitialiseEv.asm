.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad15m_bDebugCamPCOnE:byte
extern _ZN4CPad20m_bMapPadOneToPadTwoE:byte
extern _ZN4CPad5ClearEbb:near
extern unk_b73562:byte
extern unk_b737ca:byte
public _ZN4CPad10InitialiseEv
public loc_541d96
.text segment byte public use32 'CODE'
_ZN4CPad10InitialiseEv:
push esi
mov esi, offset unk_b73562
loc_541d96:
push 1
push 1
lea ecx, [esi - 010Ah]
call near ptr _ZN4CPad5ClearEbb
mov word ptr [esi], 0
add esi, 0134h
cmp esi, offset unk_b737ca
jl short loc_541d96
mov byte ptr ds:[_ZN4CPad20m_bMapPadOneToPadTwoE], 0
mov byte ptr ds:[_ZN4CPad15m_bDebugCamPCOnE], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
