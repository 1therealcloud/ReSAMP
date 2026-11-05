.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CColAccel12cacheLoadColEv:near
extern _ZN9CColAccel14isCacheLoadingEv:near
extern _ZN9CColStore16LoadAllCollisionEv:near
public _ZN9CColStore20LoadAllBoundingBoxesEv
public loc_4113de
.text segment byte public use32 'CODE'
_ZN9CColStore20LoadAllBoundingBoxesEv:
call near ptr _ZN9CColAccel14isCacheLoadingEv
test al, al
je short loc_4113de
jmp near ptr _ZN9CColAccel12cacheLoadColEv
loc_4113de:
jmp near ptr _ZN9CColStore16LoadAllCollisionEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
