.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __errno:near
extern __setmode_lk:near
extern __try:near
extern sub_833d6d:near
extern sub_836ace:near
extern unk_88def8:byte
extern unk_c9c2fc:byte
extern unk_c9c300:byte
public __setmode
public loc_836aae
public loc_836abd
.text segment byte public use32 'CODE'
__setmode:
push 0Ch
push offset unk_88def8
call near ptr __try
mov ebx, dword ptr [ebp + 8]
cmp ebx, dword ptr ds:[unk_c9c2fc]
db 073h,06Ch ; jae 0x836ad6
mov eax, ebx
sar eax, 5
lea edi, [eax*4 + unk_c9c300]
mov eax, ebx
and eax, 01Fh
lea esi, [eax + eax*8]
shl esi, 2
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
db 074h,04Ch ; je 0x836ad6
push ebx
call near ptr sub_833d6d
pop ecx
and dword ptr [ebp - 4], 0
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
je short loc_836aae
push dword ptr [ebp + 0Ch]
push ebx
call near ptr __setmode_lk
pop ecx
pop ecx
mov dword ptr [ebp - 01Ch], eax
jmp short loc_836abd
loc_836aae:
call near ptr __errno
mov dword ptr [eax], 9
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
loc_836abd:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_836ace
mov eax, dword ptr [ebp - 01Ch]
db 0EBh,019h ; jmp 0x836ae4
mov ebx, dword ptr [ebp + 8]
.text ends
end
