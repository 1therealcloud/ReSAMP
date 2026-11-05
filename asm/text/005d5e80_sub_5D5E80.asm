.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859000:byte
public _sub_5D5E80
.text segment byte public use32 'CODE'
_sub_5D5E80:
fld dword ptr [esp + 4]
push esi
fmul dword ptr ds:[unk_859000]
mov esi, ecx
call near ptr __ftol2
mov byte ptr [esi], al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
