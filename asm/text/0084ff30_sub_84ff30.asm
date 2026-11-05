.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _PlayerClothes:byte
extern unk_bc1ca0:byte
extern unk_bc1ce8:byte
extern unk_bc1cec:byte
public sub_84ff30
.text segment byte public use32 'CODE'
sub_84ff30:
push edi
xor eax, eax
mov ecx, 0Ah
mov edi, offset _PlayerClothes
rep stosd
mov ecx, 012h
mov edi, offset unk_bc1ca0
rep stosd
mov dword ptr ds:[unk_bc1ce8], eax
mov dword ptr ds:[unk_bc1cec], eax
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
