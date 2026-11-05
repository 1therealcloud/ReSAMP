.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CCamera20m_bUseMouse3rdPersonE:byte
public _ZN4CCam22Using3rdPersonMouseCamEv
public loc_50a863
.text segment byte public use32 'CODE'
_ZN4CCam22Using3rdPersonMouseCamEv:
mov al, byte ptr ds:[_ZN7CCamera20m_bUseMouse3rdPersonE]
test al, al
je short loc_50a863
cmp word ptr [ecx + 0Ch], 4
jne short loc_50a863
mov al, 1
ret
loc_50a863:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
