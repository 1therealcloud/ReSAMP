.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba8704:byte
extern unk_ba8715:byte
public _ZN6CRadar23GetActualBlipArrayIndexEi
public loc_58289b
public loc_58289e
.text segment byte public use32 'CODE'
_ZN6CRadar23GetActualBlipArrayIndexEi:
mov ecx, dword ptr [esp + 4]
cmp ecx, -1
je short loc_58289b
mov eax, ecx
and eax, 0FFFFh
lea edx, [eax + eax*4]
shl edx, 3
shr ecx, 010h
cmp cx, word ptr [edx + unk_ba8704]
jne short loc_58289b
test byte ptr [edx + unk_ba8715], 2
jne short loc_58289e
loc_58289b:
or eax, 0FFFFFFFFh
loc_58289e:
ret
db 090h
.text ends
end
