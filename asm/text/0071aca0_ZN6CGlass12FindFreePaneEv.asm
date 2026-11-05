.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CGlass11aGlassPanesE:byte
extern unk_c71c65:byte
extern unk_c73015:byte
public _ZN6CGlass12FindFreePaneEv
public loc_71aca7
public loc_71acbb
.text segment byte public use32 'CODE'
_ZN6CGlass12FindFreePaneEv:
xor eax, eax
mov ecx, offset unk_c71c65
loc_71aca7:
cmp byte ptr [ecx], 0
je short loc_71acbb
add ecx, 070h
inc eax
cmp ecx, offset unk_c73015
jl short loc_71aca7
xor eax, eax
ret
loc_71acbb:
imul eax, eax, 070h
add eax, offset _ZN6CGlass11aGlassPanesE
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
