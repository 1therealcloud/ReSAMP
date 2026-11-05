.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRope6RenderEv:near
extern _ZN6CRopes6aRopesE:byte
extern unk_b781f8:byte
public _ZN6CRopes6RenderEv
public loc_556ae6
public loc_556af7
.text segment byte public use32 'CODE'
_ZN6CRopes6RenderEv:
push esi
mov esi, offset _ZN6CRopes6aRopesE
loc_556ae6:
mov al, byte ptr [esi + 0325h]
test al, al
je short loc_556af7
mov ecx, esi
call near ptr _ZN5CRope6RenderEv
loc_556af7:
add esi, 0328h
cmp esi, offset unk_b781f8
jl short loc_556ae6
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
