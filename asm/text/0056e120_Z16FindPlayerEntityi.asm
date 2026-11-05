.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
public _Z16FindPlayerEntityi
public loc_56e12f
public loc_56e152
.text segment byte public use32 'CODE'
_Z16FindPlayerEntityi:
mov eax, dword ptr [esp + 4]
test eax, eax
jge short loc_56e12f
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
loc_56e12f:
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_56e152
mov ecx, dword ptr [eax + 058Ch]
test ecx, ecx
je short loc_56e152
mov eax, ecx
loc_56e152:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
