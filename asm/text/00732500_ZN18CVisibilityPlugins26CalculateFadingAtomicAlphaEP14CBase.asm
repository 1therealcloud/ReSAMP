.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN9CRenderer16ms_fFarClipPlaneE:byte
extern _ZN9CRenderer18ms_lowLodDistScaleE:byte
extern __ftol2:near
extern fOne:byte
extern fTrainPlaneLODDistance:byte
extern g_blendDist_:byte
extern unk_85862c:byte
extern unk_863e0c:byte
extern unk_b6f118:byte
public _ZN18CVisibilityPlugins26CalculateFadingAtomicAlphaEP14CBaseModelInfoP7CEntityf
public loc_732535
public loc_732550
public loc_73256f
public loc_732571
public loc_73257f
public loc_7325a2
.text segment byte public use32 'CODE'
_ZN18CVisibilityPlugins26CalculateFadingAtomicAlphaEP14CBaseModelInfoP7CEntityf:
push ecx
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 024h]
db 0C7h,044h,024h,00h,00h,00h,0A0h,041h ; mov dword ptr [esp], 0x41a00000
fadd dword ptr ds:[_ZN9CRenderer16ms_fFarClipPlaneE]
fld dword ptr ds:[unk_b6f118]
fmul dword ptr [ecx + 018h]
fst dword ptr [esp + 8]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_732535
fstp st(0)
fld dword ptr [esp + 8]
loc_732535:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [edx + 030h]
test eax, eax
jne short loc_73257f
fld dword ptr [ecx + 018h]
fcom st(1)
fnstsw ax
test ah, 5
jnp short loc_732550
fstp st(0)
fld st(0)
loc_732550:
fcom dword ptr ds:[fTrainPlaneLODDistance]
fnstsw ax
test ah, 041h
jne short loc_73256f
fmul dword ptr ds:[unk_863e0c]
fadd dword ptr ds:[unk_85862c]
db 0D9h,05Ch,024h,00h ; fstp dword ptr [esp]
jmp short loc_732571
loc_73256f:
fstp st(0)
loc_732571:
mov eax, dword ptr [edx + 01Ch]
test ah, 1
je short loc_73257f
fmul dword ptr ds:[_ZN9CRenderer18ms_lowLodDistScaleE]
loc_73257f:
fadd dword ptr ds:[g_blendDist_]
fsub dword ptr [esp + 010h]
db 0D8h,074h,024h,00h ; fdiv dword ptr [esp]
fcom dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_7325a2
fstp st(0)
fld dword ptr ds:[fOne]
loc_7325a2:
movzx ecx, byte ptr [ecx + 0Ch]
mov dword ptr [esp + 8], ecx
fild dword ptr [esp + 8]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
