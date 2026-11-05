.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f7730:near
public _sub_5F8750
.text segment byte public use32 'CODE'
_sub_5F8750:
push esi
mov esi, ecx
lea eax, [esi + 0Ch]
push eax
call near ptr sub_5f7730
lea ecx, [esi + 014Ch]
push ecx
mov ecx, esi
call near ptr sub_5f7730
lea edx, [esi + 0ACh]
push edx
mov ecx, esi
call near ptr sub_5f7730
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
