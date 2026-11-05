.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern _max_0:near
extern fZero:byte
extern unk_858b8c:byte
extern unk_86d1d8:byte
extern unk_b7cee4:byte
public CPlayerPed__StillCanRun
public loc_60a5c0
public loc_60a5c6
public loc_60a5fe
.text segment byte public use32 'CODE'
CPlayerPed__StillCanRun:
mov al, byte ptr [esp + 4]
test al, al
push esi
mov esi, ecx
je short loc_60a5c6
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov cl, byte ptr [eax + unk_b7cee4]
test cl, cl
jne short loc_60a5c0
mov esi, dword ptr [esi + 0480h]
test byte ptr [esi + 034h], 2
jne short loc_60a5c0
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jnp short loc_60a5c0
fld dword ptr [esi + 018h]
fcomp dword ptr ds:[unk_86d1d8]
fnstsw ax
test ah, 041h
jne short loc_60a5fe
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
push ecx
fmul dword ptr [esp + 010h]
fsubr dword ptr [esi + 018h]
fstp dword ptr [esp]
push 0C3160000h
call near ptr _max_0
fstp dword ptr [esi + 018h]
add esp, 8
loc_60a5c0:
mov al, 1
pop esi
ret 8
loc_60a5c6:
push edi
mov edi, dword ptr [esi + 0480h]
push 7
call near ptr _ZN6CStats23GetFatAndMuscleModifierE17eStatModAbilities
fcomp dword ptr [edi + 018h]
add esp, 4
pop edi
fnstsw ax
test ah, 041h
jne short loc_60a5fe
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov esi, dword ptr [esi + 0480h]
fmul dword ptr [esp + 0Ch]
fmul dword ptr ds:[unk_858b8c]
fadd dword ptr [esi + 018h]
fstp dword ptr [esi + 018h]
loc_60a5fe:
xor al, al
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
