.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858b38:byte
public _ZN6CTrain13SetTrainSpeedEPS_f
public loc_6f5e48
.text segment byte public use32 'CODE'
_ZN6CTrain13SetTrainSpeedEPS_f:
fld dword ptr [esp + 8]
mov eax, dword ptr [esp + 4]
fmul dword ptr ds:[unk_858b38]
mov cl, byte ptr [eax + 05B8h]
test cl, 040h
fst dword ptr [eax + 05A4h]
jne short loc_6f5e48
fchs
fstp dword ptr [eax + 05A4h]
ret
loc_6f5e48:
fstp st(0)
ret
db 090h,090h,090h,090h,090h
.text ends
end
