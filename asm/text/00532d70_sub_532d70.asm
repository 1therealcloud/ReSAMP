.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpMaterialUVAnimAddAnimTime:near
extern _RpMaterialUVAnimApplyUpdate:near
extern _RpMaterialUVAnimExists:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern unk_858b38:byte
public sub_532d70
public loc_532da1
.text segment byte public use32 'CODE'
sub_532d70:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _RpMaterialUVAnimExists
add esp, 4
test eax, eax
je short loc_532da1
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
fmul dword ptr ds:[unk_858b38]
fstp dword ptr [esp]
push esi
call near ptr _RpMaterialUVAnimAddAnimTime
push esi
call near ptr _RpMaterialUVAnimApplyUpdate
add esp, 0Ch
loc_532da1:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
