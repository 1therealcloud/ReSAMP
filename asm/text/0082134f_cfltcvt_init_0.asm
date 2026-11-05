.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __cfltcvt:near
extern __cropzeros:near
extern __fassign:near
extern __forcdecpt:near
extern __positive:near
extern unk_8e30f0:byte
extern unk_8e30f4:byte
extern unk_8e30f8:byte
extern unk_8e30fc:byte
extern unk_8e3100:byte
extern unk_8e3104:byte
extern unk_c9abfc:byte
public __cfltcvt_init_0
.text segment byte public use32 'CODE'
__cfltcvt_init_0:
mov eax, offset __cfltcvt
mov dword ptr ds:[unk_8e30f0], eax
mov dword ptr ds:[unk_8e30f4], offset __cropzeros
mov dword ptr ds:[unk_8e30f8], offset __fassign
mov dword ptr ds:[unk_8e30fc], offset __forcdecpt
mov dword ptr ds:[unk_8e3100], offset __positive
mov dword ptr ds:[unk_8e3104], eax
ret
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9abfc]
mov dword ptr ds:[unk_c9abfc], ecx
ret
.text ends
end
