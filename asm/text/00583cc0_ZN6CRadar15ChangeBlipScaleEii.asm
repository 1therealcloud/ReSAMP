.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba67a1:byte
extern unk_ba8704:byte
extern unk_ba870c:byte
extern unk_ba8715:byte
public _ZN6CRadar15ChangeBlipScaleEii
public loc_583ceb
public loc_583cee
public loc_583d01
public loc_583d11
.text segment byte public use32 'CODE'
_ZN6CRadar15ChangeBlipScaleEii:
mov ecx, dword ptr [esp + 4]
cmp ecx, -1
je short loc_583ceb
mov eax, ecx
and eax, 0FFFFh
lea edx, [eax + eax*4]
shl edx, 3
shr ecx, 010h
cmp cx, word ptr [edx + unk_ba8704]
jne short loc_583ceb
test byte ptr [edx + unk_ba8715], 2
jne short loc_583cee
loc_583ceb:
or eax, 0FFFFFFFFh
loc_583cee:
mov cl, byte ptr ds:[unk_ba67a1]
test cl, cl
mov ecx, 1
jne short loc_583d01
mov ecx, dword ptr [esp + 8]
loc_583d01:
cmp eax, -1
je short loc_583d11
lea eax, [eax + eax*4]
mov word ptr [eax*8 + unk_ba870c], cx
loc_583d11:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
