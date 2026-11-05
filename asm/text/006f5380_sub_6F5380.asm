.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_859000:byte
public _sub_6F5380
.text segment byte public use32 'CODE'
_sub_6F5380:
fld dword ptr [esp + 4]
push esi
fmul dword ptr ds:[unk_859000]
mov esi, ecx
call near ptr __ftol2
mov word ptr [esi], ax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
