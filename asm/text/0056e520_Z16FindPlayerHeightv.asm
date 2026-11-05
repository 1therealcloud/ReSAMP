.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
public _Z16FindPlayerHeightv
public loc_56e53e
.text segment byte public use32 'CODE'
_Z16FindPlayerHeightv:
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_56e53e
fld dword ptr [ecx + 038h]
ret
loc_56e53e:
fld dword ptr [eax + 0Ch]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
