.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba8704:byte
extern unk_ba8715:byte
extern unk_ba8716:byte
public _ZN6CRadar22SetCoordBlipAppearanceEih
public loc_583ea8
.text segment byte public use32 'CODE'
_ZN6CRadar22SetCoordBlipAppearanceEih:
mov edx, dword ptr [esp + 4]
cmp edx, -1
je short loc_583ea8
mov ecx, edx
and ecx, 0FFFFh
lea eax, [ecx + ecx*4]
shl eax, 3
shr edx, 010h
cmp dx, word ptr [eax + unk_ba8704]
jne short loc_583ea8
mov dl, byte ptr [eax + unk_ba8715]
test dl, 2
je short loc_583ea8
cmp ecx, -1
je short loc_583ea8
mov cl, byte ptr [eax + unk_ba8716]
and cl, 03Ch
cmp cl, 010h
jne short loc_583ea8
mov cl, byte ptr [esp + 8]
cmp cl, 2
ja short loc_583ea8
and dl, 03Fh
shl cl, 6
or dl, cl
mov byte ptr [eax + unk_ba8715], dl
loc_583ea8:
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
