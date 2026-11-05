.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __ftol2:near
extern unk_858c4c:byte
public _ZN10FxSystem_c11SetRateMultEf
.text segment byte public use32 'CODE'
_ZN10FxSystem_c11SetRateMultEf:
fld dword ptr [esp + 4]
push esi
fmul dword ptr ds:[unk_858c4c]
mov esi, ecx
call near ptr __ftol2
mov word ptr [esi + 05Eh], ax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
