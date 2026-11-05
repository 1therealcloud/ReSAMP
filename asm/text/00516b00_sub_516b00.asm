.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CCamera21CalculateGroundHeightEj:near
public sub_516b00
.text segment byte public use32 'CODE'
sub_516b00:
push esi
push 0
mov esi, ecx
call near ptr _ZN7CCamera21CalculateGroundHeightEj
movzx eax, byte ptr [esi + 059h]
imul eax, eax, 0238h
fsubr dword ptr [eax + esi*1 + 0318h]
pop esi
ret
db 090h,090h,090h
.text ends
end
