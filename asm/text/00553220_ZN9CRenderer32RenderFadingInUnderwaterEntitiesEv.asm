.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17SetAmbientColoursv:near
extern _Z21DeActivateDirectionalv:near
extern _ZN18CVisibilityPlugins30RenderFadingUnderwaterEntitiesEv:near
public _ZN9CRenderer32RenderFadingInUnderwaterEntitiesEv
.text segment byte public use32 'CODE'
_ZN9CRenderer32RenderFadingInUnderwaterEntitiesEv:
call near ptr _Z21DeActivateDirectionalv
call near ptr _Z17SetAmbientColoursv
jmp near ptr _ZN18CVisibilityPlugins30RenderFadingUnderwaterEntitiesEv
db 090h
.text ends
end
