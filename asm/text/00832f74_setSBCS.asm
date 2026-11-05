.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9c080:byte
extern unk_c9c088:byte
extern unk_c9c0a0:byte
extern unk_c9c1a4:byte
extern unk_c9c1b0:byte
public _setSBCS
.text segment byte public use32 'CODE'
_setSBCS:
push edi
push 040h
xor eax, eax
pop ecx
mov edi, offset unk_c9c0a0
rep stosd
stosb
xor eax, eax
mov dword ptr ds:[unk_c9c1a4], eax
mov dword ptr ds:[unk_c9c088], eax
mov dword ptr ds:[unk_c9c080], eax
mov edi, offset unk_c9c1b0
stosd
stosd
stosd
pop edi
ret
.text ends
end
