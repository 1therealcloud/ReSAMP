.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba8708:byte
extern unk_ba870c:byte
extern unk_ba8710:byte
extern unk_ba8714:byte
extern unk_ba8715:byte
extern unk_ba8716:byte
public _ZN6CRadar15ClearActualBlipEi
public loc_587c5e
.text segment byte public use32 'CODE'
_ZN6CRadar15ClearActualBlipEi:
mov eax, dword ptr [esp + 4]
xor edx, edx
cmp eax, edx
jl short loc_587c5e
cmp eax, 0AFh
jge short loc_587c5e
lea eax, [eax + eax*4]
shl eax, 3
mov ecx, 1
mov word ptr [eax + unk_ba870c], cx
mov byte ptr [eax + unk_ba8715], cl
mov cl, byte ptr [eax + unk_ba8716]
and cl, 0C0h
mov dword ptr [eax + unk_ba8708], 03F800000h
mov dword ptr [eax + unk_ba8710], edx
mov byte ptr [eax + unk_ba8714], dl
mov byte ptr [eax + unk_ba8716], cl
loc_587c5e:
ret
db 090h
.text ends
end
