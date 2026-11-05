.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba8704:byte
extern unk_ba8714:byte
extern unk_ba8715:byte
public _ZN6CRadar13SetBlipSpriteEii
public loc_583daa
.text segment byte public use32 'CODE'
_ZN6CRadar13SetBlipSpriteEii:
mov ecx, dword ptr [esp + 4]
cmp ecx, -1
je short loc_583daa
mov eax, ecx
and eax, 0FFFFh
lea edx, [eax + eax*4]
shl edx, 3
shr ecx, 010h
cmp cx, word ptr [edx + unk_ba8704]
jne short loc_583daa
test byte ptr [edx + unk_ba8715], 2
je short loc_583daa
cmp eax, -1
je short loc_583daa
mov al, byte ptr [esp + 8]
mov byte ptr [edx + unk_ba8714], al
loc_583daa:
ret
db 090h,090h,090h,090h,090h
.text ends
end
