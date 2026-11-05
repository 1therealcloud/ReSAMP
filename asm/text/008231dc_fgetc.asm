.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __filbuf:near
extern __lock_file:near
extern __try:near
extern sub_823224:near
extern unk_887ed8:byte
public _fgetc
public loc_823205
public loc_82320c
.text segment byte public use32 'CODE'
_fgetc:
push 0Ch
push offset unk_887ed8
call near ptr __try
mov esi, dword ptr [ebp + 8]
push esi
call near ptr __lock_file
pop ecx
and dword ptr [ebp - 4], 0
dec dword ptr [esi + 4]
js short loc_823205
mov ecx, dword ptr [esi]
movzx eax, byte ptr [ecx]
inc ecx
mov dword ptr [esi], ecx
jmp short loc_82320c
loc_823205:
push esi
call near ptr __filbuf
pop ecx
loc_82320c:
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_823224
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
mov esi, dword ptr [ebp + 8]
.text ends
end
