.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858fb4:byte
public _ZN10FxSystem_c12SetConstTimeEhf
.text segment byte public use32 'CODE'
_ZN10FxSystem_c12SetConstTimeEhf:
fld dword ptr [esp + 8]
mov al, byte ptr [esp + 4]
fmul dword ptr ds:[unk_858fb4]
push esi
mov esi, ecx
mov byte ptr [esi + 052h], al
call near ptr __ftol2
mov word ptr [esi + 05Ch], ax
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
