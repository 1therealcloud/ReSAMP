.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern gCurDistForCam:byte
extern unk_8cc8e0:byte
extern unk_8ccb80:byte
extern unk_b6fe88:byte
public sub_50cc50
public loc_50cc65
public loc_50cc6c
public loc_50cc95
.text segment byte public use32 'CODE'
sub_50cc50:
mov eax, dword ptr [esp + 4]
sub eax, 0
je short loc_50cc65
dec eax
jne short loc_50cc95
mov eax, dword ptr [esp + 8]
add eax, 6
jmp short loc_50cc6c
loc_50cc65:
mov eax, dword ptr [esp + 8]
add eax, 3
loc_50cc6c:
movzx ecx, byte ptr ds:[unk_8ccb80]
cmp eax, ecx
je short loc_50cc95
lea edx, [eax + eax*2]
mov byte ptr ds:[unk_8ccb80], al
lea eax, [edx*8 + unk_8cc8e0]
mov dword ptr ds:[gCurDistForCam], 03F800000h
mov dword ptr ds:[unk_b6fe88], eax
loc_50cc95:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
