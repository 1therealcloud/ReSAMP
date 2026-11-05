.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba8704:byte
extern unk_ba8715:byte
public _ZN6CRadar20ChangeBlipBrightnessEii
public loc_583cb6
public loc_583cbc
.text segment byte public use32 'CODE'
_ZN6CRadar20ChangeBlipBrightnessEii:
mov edx, dword ptr [esp + 4]
cmp edx, -1
je short loc_583cbc
mov ecx, edx
and ecx, 0FFFFh
lea eax, [ecx + ecx*4]
shl eax, 3
shr edx, 010h
cmp dx, word ptr [eax + unk_ba8704]
jne short loc_583cbc
test byte ptr [eax + unk_ba8715], 2
je short loc_583cbc
cmp ecx, -1
je short loc_583cbc
mov edx, dword ptr [esp + 8]
mov ecx, 1
cmp edx, ecx
jne short loc_583cb6
and byte ptr [eax + unk_ba8715], 0FEh
ret
loc_583cb6:
or byte ptr [eax + unk_ba8715], cl
loc_583cbc:
ret
db 090h,090h,090h
.text ends
end
