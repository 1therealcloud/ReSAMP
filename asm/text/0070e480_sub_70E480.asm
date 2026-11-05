.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CSprite17FlushSpriteBufferEv:near
extern unk_c6a158:byte
public _sub_70E480
public loc_70e491
.text segment byte public use32 'CODE'
_sub_70E480:
cmp dword ptr ds:[unk_c6a158], 0180h
jl short loc_70e491
jmp near ptr _ZN7CSprite17FlushSpriteBufferEv
loc_70e491:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
