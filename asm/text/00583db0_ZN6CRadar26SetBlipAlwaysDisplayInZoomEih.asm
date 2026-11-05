.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba8704:byte
extern unk_ba8715:byte
public _ZN6CRadar26SetBlipAlwaysDisplayInZoomEih
public loc_583df5
.text segment byte public use32 'CODE'
_ZN6CRadar26SetBlipAlwaysDisplayInZoomEih:
mov edx, dword ptr [esp + 4]
cmp edx, -1
je short loc_583df5
mov eax, edx
and eax, 0FFFFh
lea ecx, [eax + eax*4]
shl ecx, 3
shr edx, 010h
cmp dx, word ptr [ecx + unk_ba8704]
jne short loc_583df5
mov dl, byte ptr [ecx + unk_ba8715]
test dl, 2
je short loc_583df5
cmp eax, -1
je short loc_583df5
mov al, byte ptr [esp + 8]
shl al, 4
xor al, dl
and al, 010h
xor dl, al
mov byte ptr [ecx + unk_ba8715], dl
loc_583df5:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
