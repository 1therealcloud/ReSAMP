.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_858c24:byte
public _ZN7CCamera19ProcessWideScreenOnEv
public loc_50b8cb
.text segment byte public use32 'CODE'
_ZN7CCamera19ProcessWideScreenOnEv:
mov dl, byte ptr [ecx + 03Ch]
xor eax, eax
db 03Ah,0D0h ; cmp dl, al
jne short loc_50b8cb
movzx eax, byte ptr [ecx + 059h]
imul eax, eax, 0238h
fld dword ptr [eax + ecx*1 + 0228h]
mov dword ptr [ecx + 016Ch], 03F800000h
fmul dword ptr ds:[unk_858c24]
mov dword ptr [ecx + 0144h], 041F00000h
fstp dword ptr [ecx + 0134h]
ret
loc_50b8cb:
mov byte ptr [ecx + 03Ch], al
mov byte ptr [ecx + 03Dh], al
mov dword ptr [ecx + 0144h], eax
mov dword ptr [ecx + 0134h], eax
mov dword ptr [ecx + 016Ch], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
