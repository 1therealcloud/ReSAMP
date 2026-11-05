.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_caf000:byte
extern unk_caf004:byte
public __rwProcessorInitialize
_rwcseg segment byte public use32 'CODE'
__rwProcessorInitialize:
push eax
wait
fnstcw word ptr ds:[unk_caf000]
mov eax, dword ptr ds:[unk_caf000]
mov dword ptr ds:[unk_caf004], eax
and eax, 0FFFFFCFFh
or eax, 03Fh
mov dword ptr ds:[unk_caf000], eax
fldcw word ptr ds:[unk_caf000]
pop eax
ret
_rwcseg ends
end
