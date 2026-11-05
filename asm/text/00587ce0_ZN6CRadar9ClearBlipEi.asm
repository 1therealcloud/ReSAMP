.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar15ClearActualBlipEi:near
extern unk_ba8704:byte
extern unk_ba8715:byte
public _ZN6CRadar9ClearBlipEi
public loc_587d19
.text segment byte public use32 'CODE'
_ZN6CRadar9ClearBlipEi:
mov ecx, dword ptr [esp + 4]
cmp ecx, -1
je short loc_587d19
mov eax, ecx
and eax, 0FFFFh
lea edx, [eax + eax*4]
shl edx, 3
shr ecx, 010h
cmp cx, word ptr [edx + unk_ba8704]
jne short loc_587d19
test byte ptr [edx + unk_ba8715], 2
je short loc_587d19
cmp eax, -1
je short loc_587d19
mov dword ptr [esp + 4], eax
jmp near ptr _ZN6CRadar15ClearActualBlipEi
loc_587d19:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
