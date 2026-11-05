.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN17CRegisteredCorona6UpdateEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CCamera16GetLookDirectionEv:near
extern _ZN8CCoronas10LightsMultE:byte
extern _ZN8CCoronas28bChangeBrightnessImmediatelyE:byte
extern _ZN8CCoronas8aCoronasE:byte
extern fOne:byte
extern unk_858b10:byte
extern unk_b6f081:byte
extern unk_b6f1a3:byte
extern unk_b6f1a4:byte
extern unk_b6f1a5:byte
extern unk_c3ef58:byte
public _ZN8CCoronas6UpdateEv
public loc_6fae1f
public loc_6fae25
public loc_6fae44
public loc_6fae51
public loc_6fae5e
public loc_6fae6f
public loc_6fae83
public loc_6fae99
public loc_6faea4
public loc_6faeb2
.text segment byte public use32 'CODE'
_ZN8CCoronas6UpdateEv:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b10]
fadd dword ptr ds:[_ZN8CCoronas10LightsMultE]
fld dword ptr ds:[fOne]
fcomp st(1)
fnstsw ax
test ah, 5
jp short loc_6fae1f
fstp st(0)
mov dword ptr ds:[_ZN8CCoronas10LightsMultE], 03F800000h
jmp short loc_6fae25
loc_6fae1f:
fstp dword ptr ds:[_ZN8CCoronas10LightsMultE]
loc_6fae25:
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov cl, byte ptr [eax + unk_b6f1a4]
push esi
xor esi, esi
test cl, cl
je short loc_6fae44
mov esi, 1
loc_6fae44:
mov cl, byte ptr [eax + unk_b6f1a5]
test cl, cl
je short loc_6fae51
or esi, 2
loc_6fae51:
mov cl, byte ptr [eax + unk_b6f1a3]
test cl, cl
je short loc_6fae5e
or esi, 4
loc_6fae5e:
mov ecx, offset TheCamera
call near ptr _ZN7CCamera16GetLookDirectionEv
test eax, eax
jne short loc_6fae6f
or esi, 8
loc_6fae6f:
cmp esi, dword ptr ds:[unk_c3ef58]
je short loc_6fae83
mov dword ptr ds:[_ZN8CCoronas28bChangeBrightnessImmediatelyE], 3
jmp short loc_6fae99
loc_6fae83:
mov eax, dword ptr ds:[_ZN8CCoronas28bChangeBrightnessImmediatelyE]
dec eax
xor ecx, ecx
test eax, eax
setl cl
dec ecx
and ecx, eax
mov dword ptr ds:[_ZN8CCoronas28bChangeBrightnessImmediatelyE], ecx
loc_6fae99:
mov dword ptr ds:[unk_c3ef58], esi
mov esi, offset _ZN8CCoronas8aCoronasE
loc_6faea4:
mov eax, dword ptr [esi + 0Ch]
test eax, eax
je short loc_6faeb2
mov ecx, esi
call near ptr _ZN17CRegisteredCorona6UpdateEv
loc_6faeb2:
add esi, 03Ch
cmp esi, offset unk_c3ef58
jl short loc_6faea4
pop esi
ret
db 090h
.text ends
end
