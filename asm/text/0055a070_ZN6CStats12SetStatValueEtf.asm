.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CStats14StatTypesFloatE:byte
extern _ZN6CStats20CheckForStatsMessageEb:near
extern __ftol2:near
extern unk_b78e20:byte
public _ZN6CStats12SetStatValueEtf
public loc_55a090
.text segment byte public use32 'CODE'
_ZN6CStats12SetStatValueEtf:
fld dword ptr [esp + 8]
push esi
mov si, word ptr [esp + 8]
cmp si, 052h
jae short loc_55a090
movzx eax, si
pop esi
fstp dword ptr [eax*4 + _ZN6CStats14StatTypesFloatE]
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
loc_55a090:
call near ptr __ftol2
movzx edx, si
movsx ecx, ax
mov dword ptr [edx*4 + unk_b78e20], ecx
pop esi
jmp near ptr _ZN6CStats20CheckForStatsMessageEb
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
