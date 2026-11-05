.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c6c158:byte
extern unk_c6e388:byte
extern unk_c6e38c:byte
extern unk_c6e390:byte
extern unk_c6e93c:byte
extern unk_c6e940:byte
extern unk_c6e944:byte
extern unk_c6e948:byte
extern unk_c6e94c:byte
extern unk_c6e950:byte
public _ZN7CClouds13MovingFogInitEv
.text segment byte public use32 'CODE'
_ZN7CClouds13MovingFogInitEv:
xor ecx, ecx
mov eax, 2
push edi
mov dword ptr ds:[unk_c6e93c], ecx
mov dword ptr ds:[unk_c6e944], eax
mov dword ptr ds:[unk_c6e948], ecx
mov dword ptr ds:[unk_c6e94c], eax
mov dword ptr ds:[unk_c6e940], 1
mov dword ptr ds:[unk_c6e950], 3
mov ecx, 057h
xor eax, eax
mov edi, offset unk_c6c158
rep stosd
stosw
mov dword ptr ds:[unk_c6e388], 03D75C28Fh
mov dword ptr ds:[unk_c6e38c], 03D75C28Fh
mov dword ptr ds:[unk_c6e390], 0
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
