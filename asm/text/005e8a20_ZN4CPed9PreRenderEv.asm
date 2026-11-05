.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPed18PreRenderAfterTestEv:near
public _ZN4CPed9PreRenderEv
public loc_5e8a2e
.text segment byte public use32 'CODE'
_ZN4CPed9PreRenderEv:
cmp dword ptr [ecx + 0530h], 032h
je short loc_5e8a2e
jmp near ptr _ZN4CPed18PreRenderAfterTestEv
loc_5e8a2e:
ret
db 090h
.text ends
end
