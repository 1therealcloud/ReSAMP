.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern Camera:byte
extern _Z24RwCameraSetNearClipPlaneP8RwCameraf:near
extern unk_858c24:byte
extern unk_8ccc84:byte
extern unk_b6ec68:byte
extern unk_b6fe88:byte
public _sub_50CB90
public loc_50cbc9
public loc_50cbcb
.text segment byte public use32 'CODE'
_sub_50CB90:
mov eax, dword ptr ds:[unk_b6fe88]
fld dword ptr [eax + 010h]
fld dword ptr [esp + 4]
fsqrt
fdiv dword ptr ds:[unk_b6ec68]
fmul dword ptr ds:[unk_8ccc84]
fld dword ptr ds:[unk_858c24]
fsub st(0), st(2)
fmulp st(1), st(0)
fadd st(0), st(1)
fst dword ptr [esp + 4]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_50cbc9
fstp dword ptr [esp + 4]
jmp short loc_50cbcb
loc_50cbc9:
fstp st(0)
loc_50cbcb:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[Camera]
push ecx
push edx
call near ptr _Z24RwCameraSetNearClipPlaneP8RwCameraf
add esp, 8
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
