.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation:near
extern _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump:near
public CPed__RestartNonPartialAnims
public loc_5ded60
public loc_5ded77
public loc_5ded84
.text segment byte public use32 'CODE'
CPed__RestartNonPartialAnims:
mov eax, dword ptr [ecx + 018h]
push eax
call near ptr _Z35RpAnimBlendClumpGetFirstAssociationP7RpClump
add esp, 4
test eax, eax
je short loc_5ded84
loc_5ded60:
xor ecx, ecx
mov cx, word ptr [eax + 02Eh]
mov dl, cl
shr dl, 4
test dl, 1
jne short loc_5ded77
or ecx, 1
mov word ptr [eax + 02Eh], cx
loc_5ded77:
push eax
call near ptr _Z29RpAnimBlendGetNextAssociationP21CAnimBlendAssociation
add esp, 4
test eax, eax
jne short loc_5ded60
loc_5ded84:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
