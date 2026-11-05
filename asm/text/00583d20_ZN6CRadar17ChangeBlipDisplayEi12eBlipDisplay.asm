.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba8704:byte
extern unk_ba8715:byte
extern unk_ba8716:byte
public _ZN6CRadar17ChangeBlipDisplayEi12eBlipDisplay
public loc_583d6a
.text segment byte public use32 'CODE'
_ZN6CRadar17ChangeBlipDisplayEi12eBlipDisplay:
mov edx, dword ptr [esp + 4]
cmp edx, -1
je short loc_583d6a
mov eax, edx
and eax, 0FFFFh
lea ecx, [eax + eax*4]
shl ecx, 3
shr edx, 010h
cmp dx, word ptr [ecx + unk_ba8704]
jne short loc_583d6a
test byte ptr [ecx + unk_ba8715], 2
je short loc_583d6a
cmp eax, -1
je short loc_583d6a
mov al, byte ptr [ecx + unk_ba8716]
xor al, byte ptr [esp + 8]
mov dl, byte ptr [ecx + unk_ba8716]
and al, 3
xor dl, al
mov byte ptr [ecx + unk_ba8716], dl
loc_583d6a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
