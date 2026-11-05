.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRope6UpdateEv:near
extern _ZN6CRopes6aRopesE:byte
extern _ZN7CReplay4ModeE:byte
extern unk_b781f8:byte
public _ZN6CRopes6UpdateEv
public loc_558d80
public loc_558d91
public loc_558da0
.text segment byte public use32 'CODE'
_ZN6CRopes6UpdateEv:
cmp byte ptr ds:[_ZN7CReplay4ModeE], 1
je short loc_558da0
push esi
mov esi, offset _ZN6CRopes6aRopesE
nop
loc_558d80:
mov al, byte ptr [esi + 0325h]
test al, al
je short loc_558d91
mov ecx, esi
call near ptr _ZN5CRope6UpdateEv
loc_558d91:
add esi, 0328h
cmp esi, offset unk_b781f8
jl short loc_558d80
pop esi
loc_558da0:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
