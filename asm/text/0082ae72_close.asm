.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __close_lk:near
extern __errno:near
extern __try:near
extern sub_82aee9:near
extern sub_833d6d:near
extern unk_88be30:byte
extern unk_c9c2fc:byte
extern unk_c9c300:byte
public __close
public loc_82aec9
public loc_82aed8
.text segment byte public use32 'CODE'
__close:
push 0Ch
push offset unk_88be30
call near ptr __try
mov ebx, dword ptr [ebp + 8]
cmp ebx, dword ptr ds:[unk_c9c2fc]
db 073h,068h ; jae 0x82aef1
mov eax, ebx
sar eax, 5
lea edi, [eax*4 + unk_c9c300]
mov eax, ebx
and eax, 01Fh
lea esi, [eax + eax*8]
shl esi, 2
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
db 074h,048h ; je 0x82aef1
push ebx
call near ptr sub_833d6d
pop ecx
and dword ptr [ebp - 4], 0
mov eax, dword ptr [edi]
test byte ptr [eax + esi*1 + 4], 1
je short loc_82aec9
push ebx
call near ptr __close_lk
pop ecx
mov dword ptr [ebp - 01Ch], eax
jmp short loc_82aed8
loc_82aec9:
call near ptr __errno
mov dword ptr [eax], 9
or dword ptr [ebp - 01Ch], 0FFFFFFFFh
loc_82aed8:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_82aee9
mov eax, dword ptr [ebp - 01Ch]
db 0EBh,021h ; jmp 0x82af07
mov ebx, dword ptr [ebp + 8]
.text ends
end
