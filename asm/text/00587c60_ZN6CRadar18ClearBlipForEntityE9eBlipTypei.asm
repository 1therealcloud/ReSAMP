.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba86f4:byte
extern unk_ba8708:byte
extern unk_ba870c:byte
extern unk_ba8710:byte
extern unk_ba8714:byte
extern unk_ba8715:byte
extern unk_ba8716:byte
public _ZN6CRadar18ClearBlipForEntityE9eBlipTypei
public loc_587c72
public loc_587cc7
.text segment byte public use32 'CODE'
_ZN6CRadar18ClearBlipForEntityE9eBlipTypei:
push ebx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 010h]
xor eax, eax
mov edx, 1
loc_587c72:
mov cl, byte ptr [eax + unk_ba8716]
xor ebx, ebx
mov bl, cl
shr ebx, 2
and ebx, 0Fh
cmp ebx, esi
jne short loc_587cc7
cmp dword ptr [eax + unk_ba86f4], ebp
jne short loc_587cc7
xor ebx, ebx
cmp eax, ebx
jl short loc_587cc7
cmp eax, 01B58h
jge short loc_587cc7
and cl, 0C0h
mov dword ptr [eax + unk_ba8708], 03F800000h
mov word ptr [eax + unk_ba870c], dx
mov dword ptr [eax + unk_ba8710], ebx
mov byte ptr [eax + unk_ba8714], bl
mov byte ptr [eax + unk_ba8715], dl
mov byte ptr [eax + unk_ba8716], cl
loc_587cc7:
add eax, 028h
cmp eax, 01B58h
jb short loc_587c72
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
