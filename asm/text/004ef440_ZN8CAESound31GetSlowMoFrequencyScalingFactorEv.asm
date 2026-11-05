.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer21GetIsSlowMotionActiveEv:near
extern fOne:byte
extern unk_8cba6c:byte
extern unk_b6f081:byte
extern unk_b6f1a8:byte
public _ZN8CAESound31GetSlowMoFrequencyScalingFactorEv
public loc_4ef46d
.text segment byte public use32 'CODE'
_ZN8CAESound31GetSlowMoFrequencyScalingFactorEv:
test byte ptr [ecx + 056h], 010h
jne short loc_4ef46d
call near ptr _ZN6CTimer21GetIsSlowMotionActiveEv
test al, al
je short loc_4ef46d
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
cmp word ptr [eax + unk_b6f1a8], 02Eh
je short loc_4ef46d
fld dword ptr ds:[unk_8cba6c]
ret
loc_4ef46d:
fld dword ptr ds:[fOne]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
