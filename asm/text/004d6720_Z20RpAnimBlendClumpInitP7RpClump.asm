.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern RpSkinGeometryGetSkin:near
extern _Z14GetFirstAtomicP7RpClump:near
extern sub_4d6510:near
extern sub_4d66a0:near
public _Z20RpAnimBlendClumpInitP7RpClump
public loc_4d674f
.text segment byte public use32 'CODE'
_Z20RpAnimBlendClumpInitP7RpClump:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _Z14GetFirstAtomicP7RpClump
add esp, 4
test eax, eax
je short loc_4d674f
mov eax, dword ptr [eax + 018h]
push eax
call near ptr RpSkinGeometryGetSkin
add esp, 4
test eax, eax
setne al
test al, al
je short loc_4d674f
mov eax, esi
pop esi
jmp near ptr sub_4d6510
loc_4d674f:
mov eax, esi
pop esi
jmp near ptr sub_4d66a0
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
