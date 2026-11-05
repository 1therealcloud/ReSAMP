.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RpAtomicCloneP8RpAtomic:near
extern _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame:near
extern _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic:near
extern _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E:near
extern pNastyClump:byte
public _Z20CloneAtomicToFrameCBP8RwObjectPv
.text segment byte public use32 'CODE'
_Z20CloneAtomicToFrameCBP8RwObjectPv:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
call near ptr _Z13RpAtomicCloneP8RpAtomic
mov esi, eax
mov eax, dword ptr [esp + 014h]
push eax
push esi
call near ptr _Z16RpAtomicSetFrameP8RpAtomicP7RwFrame
mov ecx, dword ptr ds:[pNastyClump]
push esi
push ecx
call near ptr _Z16RpClumpAddAtomicP7RpClumpP8RpAtomic
push 0
push esi
call near ptr _ZN18CVisibilityPlugins23SetAtomicRenderCallbackEP8RpAtomicPFS1_S1_E
add esp, 01Ch
mov eax, edi
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
