.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern _Z17SetAmbientColoursv:near
extern _Z21DeActivateDirectionalv:near
extern _ZN18CVisibilityPlugins20RenderFadingEntitiesEv:near
public _ZN9CRenderer22RenderFadingInEntitiesEv
.text segment byte public use32 'CODE'
_ZN9CRenderer22RenderFadingInEntitiesEv:
mov eax, dword ptr ds:[_RwEngineInstance]
push 1
push 0Eh
call dword ptr [eax + 020h]
mov ecx, dword ptr ds:[_RwEngineInstance]
push 1
push 0Ch
call dword ptr [ecx + 020h]
mov edx, dword ptr ds:[_RwEngineInstance]
push 2
push 014h
call dword ptr [edx + 020h]
add esp, 018h
call near ptr _Z21DeActivateDirectionalv
call near ptr _Z17SetAmbientColoursv
jmp near ptr _ZN18CVisibilityPlugins20RenderFadingEntitiesEv
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
