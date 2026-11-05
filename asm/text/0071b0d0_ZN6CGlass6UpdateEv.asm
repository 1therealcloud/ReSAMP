.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CFallingGlassPane6UpdateEv:near
extern _ZN6CGlass11aGlassPanesE:byte
extern unk_c72fa8:byte
public _ZN6CGlass6UpdateEv
public loc_71b0d6
public loc_71b0e4
.text segment byte public use32 'CODE'
_ZN6CGlass6UpdateEv:
push esi
mov esi, offset _ZN6CGlass11aGlassPanesE
loc_71b0d6:
mov al, byte ptr [esi + 06Dh]
test al, al
je short loc_71b0e4
mov ecx, esi
call near ptr _ZN17CFallingGlassPane6UpdateEv
loc_71b0e4:
add esi, 070h
cmp esi, offset unk_c72fa8
jl short loc_71b0d6
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
