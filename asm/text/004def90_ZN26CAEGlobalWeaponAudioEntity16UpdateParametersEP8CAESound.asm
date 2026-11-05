.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b612f0:byte
extern unk_b612fc:byte
public _ZN26CAEGlobalWeaponAudioEntity16UpdateParametersEP8CAESounds
public loc_4defb1
public loc_4defb3
public loc_4defc5
public loc_4defd0
.text segment byte public use32 'CODE'
_ZN26CAEGlobalWeaponAudioEntity16UpdateParametersEP8CAESounds:
cmp word ptr [esp + 8], -1
jne short loc_4defd0
mov ecx, dword ptr [esp + 4]
cmp ecx, dword ptr ds:[unk_b612fc]
jne short loc_4defb1
mov dword ptr ds:[unk_b612fc], 0
ret 8
loc_4defb1:
xor eax, eax
loc_4defb3:
cmp ecx, dword ptr [eax*4 + unk_b612f0]
je short loc_4defc5
inc eax
cmp eax, 3
jl short loc_4defb3
ret 8
loc_4defc5:
mov dword ptr [eax*4 + unk_b612f0], 0
loc_4defd0:
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
