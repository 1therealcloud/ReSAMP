.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_85a778:byte
public _sub_6F2C30
.text segment byte public use32 'CODE'
_sub_6F2C30:
fld dword ptr [esp + 4]
push esi
fmul dword ptr ds:[unk_85a778]
mov esi, ecx
call near ptr __ftol2
mov byte ptr [esi + 0Ah], al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
