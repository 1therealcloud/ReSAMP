.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming22LoadAllRequestedModelsEb:near
extern sub_40bbb0:near
public sub_594bf0
.text segment byte public use32 'CODE'
sub_594bf0:
push esi
push 2
mov esi, ecx
call near ptr sub_40bbb0
push 0
call near ptr _ZN10CStreaming22LoadAllRequestedModelsEb
add esp, 8
mov byte ptr [esi + 036h], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
