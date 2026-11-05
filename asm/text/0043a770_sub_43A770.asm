.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_43a710:near
extern unk_969570:byte
public _sub_43A770
public loc_43a78b
.text segment byte public use32 'CODE'
_sub_43A770:
mov al, byte ptr [esp + 4]
test al, al
mov edx, ecx
jne short loc_43a78b
mov eax, dword ptr [edx]
lea ecx, [eax + eax*2]
lea ecx, [ecx*8 + unk_969570]
call near ptr sub_43a710
loc_43a78b:
mov dword ptr [edx], 0FFFFFFFFh
mov dword ptr [edx + 4], 0FFFFFFFFh
mov dword ptr [edx + 8], 0
mov dword ptr [edx + 010h], 0
mov dword ptr [edx + 0Ch], 0
ret 4
.text ends
end
