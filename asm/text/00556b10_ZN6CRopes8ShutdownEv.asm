.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRope6RemoveEv:near
extern _ZN6CRopes6aRopesE:byte
extern unk_b781f8:byte
public _ZN6CRopes8ShutdownEv
public loc_556b16
public loc_556b27
.text segment byte public use32 'CODE'
_ZN6CRopes8ShutdownEv:
push esi
mov esi, offset _ZN6CRopes6aRopesE
loc_556b16:
mov al, byte ptr [esi + 0325h]
test al, al
je short loc_556b27
mov ecx, esi
call near ptr _ZN5CRope6RemoveEv
loc_556b27:
add esi, 0328h
cmp esi, offset unk_b781f8
jl short loc_556b16
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
