.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CCamera27SetZoomValueFollowPedScriptEs
public loc_50c17b
public loc_50c195
public loc_50c1a5
.text segment byte public use32 'CODE'
_ZN7CCamera27SetZoomValueFollowPedScriptEs:
mov ax, word ptr [esp + 4]
test ax, ax
jne short loc_50c17b
mov dword ptr [ecx + 0D8h], 03E800000h
mov byte ptr [ecx + 038h], 1
ret 4
loc_50c17b:
mov edx, 1
cmp ax, dx
jne short loc_50c195
mov dword ptr [ecx + 0D8h], 03FC00000h
mov byte ptr [ecx + 038h], dl
ret 4
loc_50c195:
db 066h,03Dh,02h,00h ; cmp ax, 2
jne short loc_50c1a5
mov dword ptr [ecx + 0D8h], 04039999Ah
loc_50c1a5:
mov byte ptr [ecx + 038h], dl
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
