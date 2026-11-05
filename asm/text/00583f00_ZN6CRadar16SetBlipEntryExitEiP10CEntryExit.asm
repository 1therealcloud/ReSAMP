.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba8704:byte
extern unk_ba8710:byte
extern unk_ba8715:byte
public _ZN6CRadar16SetBlipEntryExitEiP10CEntryExit
public loc_583f3a
.text segment byte public use32 'CODE'
_ZN6CRadar16SetBlipEntryExitEiP10CEntryExit:
mov ecx, dword ptr [esp + 4]
cmp ecx, -1
je short loc_583f3a
mov eax, ecx
and eax, 0FFFFh
lea edx, [eax + eax*4]
shl edx, 3
shr ecx, 010h
cmp cx, word ptr [edx + unk_ba8704]
jne short loc_583f3a
test byte ptr [edx + unk_ba8715], 2
je short loc_583f3a
cmp eax, -1
je short loc_583f3a
mov eax, dword ptr [esp + 8]
mov dword ptr [edx + unk_ba8710], eax
loc_583f3a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
