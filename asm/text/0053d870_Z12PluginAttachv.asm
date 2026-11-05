.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinPluginAttach:near
extern _Z16RtAnimInitializev:near
extern _Z19RpHAnimPluginAttachv:near
extern _Z19RpMatFXPluginAttachv:near
extern _Z19RpWorldPluginAttachv:near
extern _Z20NodeNamePluginAttachv:near
extern _Z20PipelinePluginAttachv:near
extern _Z20RpAnisotPluginAttachv:near
extern _Z20RpUVAnimPluginAttachv:near
extern _Z21BreakablePluginAttachv:near
extern _Z23RpAnimBlendPluginAttachv:near
extern _ZN14CCarFXRenderer15RegisterPluginsEv:near
extern _ZN16CCollisionPlugin12PluginAttachEv:near
extern _ZN18CVisibilityPlugins12PluginAttachEv:near
extern _ZN23CCustomBuildingRenderer12PluginAttachEv:near
extern _ZN9C2dEffect12PluginAttachEv:near
extern _ZN9CTxdStore12PluginAttachEv:near
public _Z12PluginAttachv
public loc_53d879
public loc_53d87c
.text segment byte public use32 'CODE'
_Z12PluginAttachv:
call near ptr _Z19RpWorldPluginAttachv
test eax, eax
jne short loc_53d87c
loc_53d879:
xor eax, eax
ret
loc_53d87c:
call near ptr RpSkinPluginAttach
test eax, eax
je short loc_53d879
call near ptr _Z16RtAnimInitializev
test eax, eax
je short loc_53d879
call near ptr _Z19RpHAnimPluginAttachv
test eax, eax
je short loc_53d879
call near ptr _Z20NodeNamePluginAttachv
test eax, eax
je short loc_53d879
call near ptr _ZN18CVisibilityPlugins12PluginAttachEv
test eax, eax
je short loc_53d879
call near ptr _Z23RpAnimBlendPluginAttachv
test eax, eax
je short loc_53d879
call near ptr _ZN9CTxdStore12PluginAttachEv
test al, al
je short loc_53d879
call near ptr _Z19RpMatFXPluginAttachv
test eax, eax
je short loc_53d879
call near ptr _Z20RpUVAnimPluginAttachv
test eax, eax
je short loc_53d879
call near ptr _ZN23CCustomBuildingRenderer12PluginAttachEv
test eax, eax
je short loc_53d879
call near ptr _ZN14CCarFXRenderer15RegisterPluginsEv
test eax, eax
je short loc_53d879
call near ptr _Z20RpAnisotPluginAttachv
call near ptr _Z21BreakablePluginAttachv
test eax, eax
je short loc_53d879
call near ptr _ZN16CCollisionPlugin12PluginAttachEv
test al, al
je short loc_53d879
call near ptr _ZN9C2dEffect12PluginAttachEv
test al, al
je near ptr loc_53d879
call near ptr _Z20PipelinePluginAttachv
neg eax
sbb eax, eax
neg eax
ret
db 090h
.text ends
end
