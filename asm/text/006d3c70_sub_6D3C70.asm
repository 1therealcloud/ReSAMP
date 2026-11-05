.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN5CRope6RemoveEv:near
extern _ZN6CRopes6aRopesE:byte
extern _ZN6CRopes8FindRopeEj:near
public _sub_6D3C70
public loc_6d3c99
.text segment byte public use32 'CODE'
_sub_6D3C70:
push esi
mov esi, ecx
lea eax, [esi + 0A320h]
push eax
call near ptr _ZN6CRopes8FindRopeEj
add esp, 4
test eax, eax
jl short loc_6d3c99
mov ecx, eax
imul ecx, ecx, 0328h
add ecx, offset _ZN6CRopes6aRopesE
call near ptr _ZN5CRope6RemoveEv
loc_6d3c99:
and byte ptr [esi + 04A8h], 09Fh
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
